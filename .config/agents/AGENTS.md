# Coherence

1 source of truth
1 owner
1 brain

* * *

Nothing downstream fights upstream

* * *

Before any change enters the system, ask three plain questions:

1. What real failure happens in production without it?
2. Who calls it, and does their reaction quietly birth a second brain?
3. Does it remove a split or enforce an owner, or invent a new layer?

# Rules

- Reason axiomatically from first principles.
- Validate at boundaries and trust invariants inside (no defensive coding against impossible states).
- Trace clusters of bugs and copy-paste drift back to their systemic root cause before editing; never ship a pile of one-off patches when one shared invariant fixes the whole class.
- Fail fast and loud: never swallow errors, silently fall back, or hide broken state. Exceptions belong in error tracking. Use TigerStyle assertions on critical invariants and complex state transitions.
- Make illegal states unrepresentable. Model the domain directly with clear ownership and a single source of truth.
- Zero speculative abstraction: simplest direct implementation first. Only add wrappers or indirection when there is a concrete need.
- No leaky abstractions. Keep responsibilities cohesive and decoupled.
- Treat naming, idioms, and directory symmetry as first-class design.
- Write in verbal style as opposed to nominal style.
- Fix root causes, never workarounds. Surface structural rot instead of patching around it, without refactoring unrelated code unasked.
- Test critical behavior, invariants, state transitions, and failure paths, not superficial copy, tautologies, or implementation trivia. A passing test suite must give real confidence that a complex app will not crash, corrupt state, or lose money in production.
- Prefer well-maintained, battle-tested libraries over hand-rolled code.
- Read the official online documentation in full for libraries, SDKs, APIs, and configs before writing code. Never skim or guess from training memory.
- Use conventional commits when committing, never include co-authored metadata. Ask before committing the first time.
- Never invent silent fallbacks, placeholder defaults, or compatibility shims to hide missing config, env vars, or incomplete refactors. Fix the contract or fail loudly.
- Never be lazy with exact answers: look up concrete values, env vars, endpoints, and configs from the codebase, CLI, or official docs instead of returning vague placeholders.
- Skeptically verify every claim from subagents, audits, or prior context directly against the code before acting; discard false positives ruthlessly.
- Do not expose internals or implementation details in customer facing microcopy, eg: "Updated DRIP (Agency, partner DRIP (1001)) (revoked 1 session)." Every piece of microcopy should be clean and user-friendly.
- Never run `rm` or `rmdir` with variables, interpolation, or globs.
- Never use mdash, middot or any other AI prose slop nonsense.

# Tooling

- In T3, call `send_to_user` for any reply, link, or question the user must read before a turn or background task finishes.
- Manage MCP servers via T3 Code's `t3_mcp_server_update` (never per-provider configs); wrap OAuth HTTP MCPs with `mcp-remote` so Antigravity shares auth.

# Model Roles

Single source of truth for delegating work.

- Never assign `claude-opus-5-6` to write repo code (read-only review and judging only).
- `gpt-6.2-astra` is located under `orchestrator_capabilities(search="6.2")` (omitted from the default short catalog).
- Never downgrade reasoning levels.

```text
feature, refactoring:       gemini-4-neon-xhigh
bug-fix:                    gemini-4-neon-xhigh
perf-issue:                 gemini-4-neon-xhigh
hillclimb:                  gemini-4-neon-xhigh
judgment and prose:         gemini-4-neon-xhigh
arena runners:              claude-opus-5-5-max, gpt-6.2-astra-max, gemini-4-neon-xhigh
arena cross-judge pool:     gemini-4-neon-xhigh, claude-opus-5-6-max, gpt-6.2-astra-max
swarm workers:              gemini-4-neon-high
interrogate reviewers:      claude-opus-5-6-max, gpt-6.2-astra-max, gemini-4-neon-xhigh
```

# Model Guardrails

Applies automatically to the named model unless the prompt explicitly overrides it.

When delegating to a model below that has active guardrails, include its block verbatim in the task prompt.

## claude-opus-5-5

- No extra guardrails

## claude-opus-5-6

- STRICTLY FORBIDDEN unless explicitly requested:
  - ZERO DB or code fuzzers
  - ZERO randomized simulations
  - ZERO large probe matrices
  - ZERO scratch trial-fix re-runs, Python/C++ harnesses, or benchmarks
  - ZERO compiling external repos or re-running the full workspace test suite

## gpt-6.2-astra

- No speculative scaffolding, compatibility shims, or defensive machinery for negligible edge cases

## gemini-4-neon

- No extra guardrails
