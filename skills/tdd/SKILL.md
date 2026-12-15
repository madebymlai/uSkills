---
name: tdd
description: TDD at public seams. Use before coding logic, state, or public interfaces, or when asked for tests/TDD.
---

# Test-Driven Development

Write spec-based tests at public seams before coding; code-exposed tests inherit the code's bugs.

## Workflow

1. Use public API seams already agreed in brief/chat; ask whoever dispatched you (proposing seams with what each catches/misses) only if seams are unnamed or behavior is unclear. Find existing tests for touched files.
2. Write seam tests for settled behavior (happy paths, boundaries, failure modes) using independent oracles. Run them before coding; verify red for the right reason (missing behavior or assertion mismatch, not syntax, import, type, or fixture errors).
3. Code cleanly until new and affected existing tests pass.
4. On green, refactor with test files untouched; if a behavior-preserving refactor breaks a test, rewrite that change-detector test at the seam. For multi-behavior work, loop per behavior instead of testing a whole subsystem up front.

## Guardrails

Never weaken assertions, skip/delete tests, or special-case test inputs. If an existing or spec-backed test blocks you, stop and report it; edit a new test only if the spec proves its oracle wrong.

Derive every test oracle from the spec, pre/post-conditions, worked examples, or captured samples, never from code-under-test helpers (tautological or bug-validating tests). Pair examples with property/invariant checks on wide input spaces.

Use state testing at public API seams; skip private state, call order, unpromised shapes, exact error prose, and bare type/property existence (change-detector tests, overspecification).

Follow the test-double fidelity ladder (real first, fakes second, stubs/mocks only at unowned external or non-deterministic boundaries); skip interaction testing on stubs or internal collaborators.

Keep assertions unconditional and specific (no guarded, empty, or truthy-only checks) to stop rotten green tests; on critical logic, run a mutation check (inject a fault; verify red).

Keep tests hermetic and deterministic: inject clock/seeded RNG, isolate state/FS, wait on conditions (no sleep), no network or order dependence, never assert unordered collection order or copy flaky patterns.

Test one coherent behavior per test, named for scenario and outcome, preventing assertion roulette so failures name what broke without reading the test.
