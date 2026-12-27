import Darwin
import Foundation

private let targetBundleID = "com.apple.accessibility.AXVisualSupportAgent"
private let trackedKey = "trackedApplications" as CFString

private let ccPrefsDir = (NSHomeDirectory() as NSString)
    .appendingPathComponent("Library/Group Containers/group.com.apple.controlcenter/Library/Preferences")
private let ccDomain = (ccPrefsDir as NSString)
    .appendingPathComponent("group.com.apple.controlcenter") as CFString
private let ccPlistPath = (ccPrefsDir as NSString)
    .appendingPathComponent("group.com.apple.controlcenter.plist")

private let watchPredicate =
    "(process == \"MenuBarAgent\" AND subsystem == \"com.apple.menubar\" AND category == \"statusItems\" AND eventMessage CONTAINS \"AXVisualSupportAgent\")"
    + " OR (process == \"AXVisualSupportAgent\" AND category == \"DisplayInUseMenuExtra\" AND eventMessage CONTAINS \"Added the menu extra\")"

private enum AppError: Error, CustomStringConvertible {
    case message(String)

    var description: String {
        switch self {
        case .message(let text): return text
        }
    }
}

private func writeStderr(_ message: String) {
    let line = message + "\n"
    line.withCString { ptr in
        _ = Darwin.write(STDERR_FILENO, ptr, strlen(ptr))
    }
}

private func requireFDA() throws {
    let fd = Darwin.open(ccPlistPath, O_RDONLY)
    if fd < 0 {
        let err = errno
        if err == EPERM || err == EACCES {
            throw AppError.message(
                "Full Disk Access required to read Control Center preferences.\n"
                + "Grant Full Disk Access to ~/.local/bin/hide-ax-icon (for LaunchAgent)\n"
                + "or your terminal in System Settings > Privacy & Security > Full Disk Access."
            )
        }
        if err == ENOENT {
            throw AppError.message("Control Center plist not found: \(ccPlistPath)")
        }
        throw AppError.message("Failed to open \(ccPlistPath): \(String(cString: strerror(err)))")
    }
    defer { Darwin.close(fd) }
    var byte: UInt8 = 0
    if Darwin.read(fd, &byte, 1) < 0 {
        let err = errno
        throw AppError.message("Failed to read \(ccPlistPath): \(String(cString: strerror(err)))")
    }
}

private func readTracked() throws -> [Any] {
    _ = CFPreferencesSynchronize(ccDomain, kCFPreferencesCurrentUser, kCFPreferencesAnyHost)
    guard let outer = CFPreferencesCopyMultiple(
        nil, ccDomain, kCFPreferencesCurrentUser, kCFPreferencesAnyHost
    ) as? [String: Any], !outer.isEmpty else {
        throw AppError.message("Control Center preferences returned empty (missing Full Disk Access?)")
    }

    guard let rawObj = outer[trackedKey as String] else {
        return []
    }
    guard let raw = rawObj as? Data else {
        throw AppError.message("Expected Data for trackedApplications, got \(type(of: rawObj))")
    }
    let decoded = try PropertyListSerialization.propertyList(from: raw, options: [], format: nil)
    guard let arr = decoded as? [Any], arr.count % 2 == 0 else {
        throw AppError.message("Unexpected trackedApplications structure")
    }
    return arr
}

private func writeTracked(_ arr: [Any]) throws {
    let data = try PropertyListSerialization.data(fromPropertyList: arr, format: .binary, options: 0)
    CFPreferencesSetValue(trackedKey, data as CFData, ccDomain, kCFPreferencesCurrentUser, kCFPreferencesAnyHost)
    guard CFPreferencesSynchronize(ccDomain, kCFPreferencesCurrentUser, kCFPreferencesAnyHost) else {
        throw AppError.message("CFPreferencesSynchronize failed for \(ccDomain)")
    }
}

private func entryBundleID(_ key: Any) -> String? {
    guard let dict = key as? [String: Any],
          let bundle = dict["bundle"] as? [String: Any],
          let bid = bundle["_0"] as? String else {
        return nil
    }
    return bid
}

private func getTrackedAllowed() throws -> Bool? {
    let arr = try readTracked()
    for i in stride(from: 0, to: arr.count, by: 2) {
        if entryBundleID(arr[i]) == targetBundleID {
            if let val = arr[i + 1] as? [String: Any],
               let allowed = val["isAllowed"] as? Bool {
                return allowed
            }
            return nil
        }
    }
    return nil
}

private func setTrackedEntry(allowed: Bool) throws {
    var arr = try readTracked()
    for i in stride(from: 0, to: arr.count, by: 2) {
        if entryBundleID(arr[i]) == targetBundleID {
            arr.removeSubrange(i..<(i + 2))
            break
        }
    }
    let keyDict: [String: Any] = ["bundle": ["_0": targetBundleID]]
    let valDict: [String: Any] = [
        "isAllowed": allowed,
        "location": keyDict,
        "menuItemLocations": [keyDict],
    ]
    arr.insert(contentsOf: [keyDict, valDict], at: 0)
    try writeTracked(arr)
}

private func removeTrackedEntry() throws {
    var arr = try readTracked()
    for i in stride(from: 0, to: arr.count, by: 2) {
        if entryBundleID(arr[i]) == targetBundleID {
            arr.removeSubrange(i..<(i + 2))
            try writeTracked(arr)
            return
        }
    }
}

private func hideOnce() throws {
    try requireFDA()
    // Live allowed -> disallowed flip so MenuBarAgent unregisters the icon's scene
    if try getTrackedAllowed() != true {
        try setTrackedEntry(allowed: true)
        Thread.sleep(forTimeInterval: 0.75)
    }
    try setTrackedEntry(allowed: false)
}

private func cmdStatus() throws {
    try requireFDA()
    let allowed = try getTrackedAllowed()
    let state = allowed.map { $0 ? "true" : "false" } ?? "not present"
    print("trackedApplications isAllowed: \(state)")
}

private func cmdHide() throws {
    try hideOnce()
    print("Hidden AXVisualSupportAgent menu bar icon.")
}

private func cmdRevert() throws {
    try requireFDA()
    try removeTrackedEntry()
    print("Reverted AXVisualSupportAgent menu bar settings to macOS defaults.")
}

private func cmdWatch() throws -> Never {
    try hideOnce()

    let proc = Process()
    proc.executableURL = URL(fileURLWithPath: "/usr/bin/log")
    proc.arguments = ["stream", "--style", "ndjson", "--predicate", watchPredicate]
    let pipe = Pipe()
    proc.standardOutput = pipe
    proc.standardError = FileHandle.standardError

    let workQueue = DispatchQueue(label: "local.hide-ax-icon.watch")
    var pendingHide: DispatchWorkItem?
    var requestedExitCode: Int32?

    let requestStop: (Int32) -> Void = { code in
        if requestedExitCode == nil {
            requestedExitCode = code
        }
        pendingHide?.cancel()
        if proc.isRunning {
            proc.terminate()
        }
    }

    let scheduleHide = {
        if requestedExitCode != nil { return }
        pendingHide?.cancel()
        let item = DispatchWorkItem {
            if requestedExitCode != nil { return }
            do {
                try hideOnce()
            } catch {
                writeStderr("hide-ax-icon watch error: \(error)")
                requestStop(1)
            }
        }
        pendingHide = item
        workQueue.asyncAfter(deadline: .now() + 0.4, execute: item)
    }

    signal(SIGINT, SIG_IGN)
    signal(SIGTERM, SIG_IGN)
    let sigSources = [SIGINT, SIGTERM].map { sig -> DispatchSourceSignal in
        let src = DispatchSource.makeSignalSource(signal: sig, queue: workQueue)
        src.setEventHandler {
            requestStop(0)
        }
        src.resume()
        return src
    }

    var lineBuffer = Data()
    pipe.fileHandleForReading.readabilityHandler = { handle in
        let chunk = handle.availableData
        if chunk.isEmpty {
            handle.readabilityHandler = nil
            return
        }
        workQueue.async {
            lineBuffer.append(chunk)
            while let nl = lineBuffer.firstIndex(of: 0x0A) {
                let lineData = lineBuffer.subdata(in: lineBuffer.startIndex..<nl)
                lineBuffer.removeSubrange(lineBuffer.startIndex...nl)
                if lineData.first == 0x7B { // '{' skips the initial "Filtering..." banner
                    scheduleHide()
                }
            }
        }
    }

    try proc.run()
    try pipe.fileHandleForWriting.close()
    withExtendedLifetime(sigSources) {
        proc.waitUntilExit()
    }
    pipe.fileHandleForReading.readabilityHandler = nil

    if let code = workQueue.sync(execute: { requestedExitCode }) {
        Darwin.exit(code)
    }
    writeStderr("log stream exited unexpectedly (status \(proc.terminationStatus))")
    Darwin.exit(1)
}

private let usage = "Usage: hide-ax-icon [hide | status | revert | watch]"

do {
    let args = Array(CommandLine.arguments.dropFirst())
    let cmd = args.first ?? "hide"
    let isHelp = args.count == 1 && (cmd == "-h" || cmd == "--help" || cmd == "help")
    if isHelp || args.count > 1 {
        if isHelp {
            print(usage)
        } else {
            writeStderr(usage)
        }
        Darwin.exit(isHelp ? 0 : 2)
    }

    switch cmd {
    case "hide":
        try cmdHide()
    case "status":
        try cmdStatus()
    case "revert":
        try cmdRevert()
    case "watch":
        try cmdWatch()
    default:
        writeStderr("Unknown command: \(cmd)\n\(usage)")
        Darwin.exit(2)
    }
} catch {
    writeStderr("\(error)")
    Darwin.exit(1)
}
