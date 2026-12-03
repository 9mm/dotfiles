# Rules

- Reason axiomatically from first principles.
- Validate at boundaries and trust invariants inside (no defensive coding against impossible states).
- Fail fast and loud: never swallow errors, silently fall back, or hide broken state. Exceptions belong in error tracking. Use TigerStyle assertions on critical invariants and complex state transitions.
- Make illegal states unrepresentable. Model the domain directly with clear ownership and a single source of truth.
- Zero speculative abstraction: simplest direct implementation first. Only add wrappers or indirection when there is a concrete need.
- No leaky abstractions. Keep responsibilities cohesive and decoupled.
- Treat naming, idioms, and directory symmetry as first-class design.
- Fix root causes, never workarounds. Surface structural rot instead of patching around it, without refactoring unrelated code unasked.
- Test critical behavior, invariants, state transitions, and failure paths, not superficial copy, tautologies, or implementation trivia. A passing test suite must give real confidence that a complex app will not crash, corrupt state, or lose money in production.
- Prefer well-maintained, battle-tested libraries over hand-rolled code.
- Read the official online documentation in full for libraries, SDKs, APIs, and configs before writing code. Never skim or guess from training memory.
- Use conventional commits when committing, never include co-authored metadata. Ask before committing the first time.
- Never run `rm` or `rmdir` with variables, interpolation, or globs.
- Never use mdash, middot or any other AI prose slop nonsense.

# Tooling

- In T3, call `send_to_user` for any reply, link, or question the user must read before a turn or background task finishes.
- Manage MCP servers via T3 Code's `t3_mcp_server_update` (never per-provider configs); wrap OAuth HTTP MCPs with `mcp-remote` so Antigravity shares auth.
