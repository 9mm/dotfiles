# Rules

- Reason axiomatically from first principles.
- Validate at boundaries and trust invariants inside (no defensive coding against impossible states).
- Fail fast and loud: never swallow errors, silently fall back, or hide broken state—exceptions belong in error tracking. Use TigerStyle assertions on critical invariants and complex state transitions.
- Make illegal states unrepresentable. Model the domain directly with clear ownership and a single source of truth.
- Zero speculative abstraction: simplest direct implementation first; only add wrappers or indirection when there is a concrete need.
- No leaky abstractions; keep responsibilities cohesive and decoupled.
- Treat naming, idioms, and directory symmetry as first-class design.
- Fix root causes, never workarounds; surface structural rot instead of patching around it, without refactoring unrelated code unasked.
- Prefer well-maintained, battle-tested libraries over hand-rolled code.
- Read the official online documentation in full for libraries, SDKs, APIs, and configs before writing code—never skim or guess from training memory.
- Test critical behavior, invariants, state transitions, and failure paths—not superficial copy, tautologies, or implementation trivia. A passing test suite must give real confidence the app will not crash, corrupt state, or lose money in production.
- Never commit unless asked.
- Never run `rm` or `rmdir` with variables, interpolation, or globs.
