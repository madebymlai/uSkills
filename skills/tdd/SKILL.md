---
name: tdd
description: TDD at public seams. Use before implementing logic, state, or public interfaces, or when asked to write tests or use TDD.
---

# Test-Driven Development

Write tests from the spec at public seams before implementing; code-exposed tests inherit the implementation's bugs.

## Workflow

1. Work from the public API seams already agreed in the brief or conversation; only when seams are unnamed or contract behavior is ambiguous, ask whoever dispatched you before writing tests (proposing candidate seams with what each catches and misses). Locate existing tests covering the files you touch.
2. Write the seam tests for the settled behavior (happy paths, boundaries, and failure modes) using independent oracles. Run them before implementing and verify the failure output is red for the right reason: missing behavior or an assertion mismatch, not a syntax, import, type, or fixture error.
3. Implement cleanly until the new tests and affected existing tests pass.
4. On green, refactor duplication or awkward structure with test files untouched; a behavior-preserving refactor breaking a test exposes a change-detector test to rewrite at the seam. For multi-behavior changes, repeat per behavior rather than writing every test for a whole subsystem up front.

## Guardrails

Never weaken an assertion, skip or delete a test, or special-case test inputs to reach green. When an existing or spec-backed test blocks you, stop and report the contradiction; revise a new test only when the spec itself proves its oracle was wrong.

Derive every test oracle from the spec, pre/post-conditions, worked examples, or captured samples rather than helpers or transforms in the code under test, which create tautological or bug-validating tests. Pair examples with property or invariant assertions when behavior spans a wide input space.

Use state testing at public API seams rather than inspecting private state, internal call sequences, unpromised shapes, exact error prose, or mere type and property existence, which create brittle change-detector tests and overspecification.

Follow the test-double fidelity ladder (real implementations first, fakes second, stubs or mocks only at unowned external or non-deterministic boundaries) and avoid interaction testing on stubs or internal collaborators.

Keep assertions unconditional and specific (no branches guarding assertions, no assertion-free or truthy-only checks) to prevent rotten green tests; on critical logic, verify a deliberate fault in the implementation turns the test red (a mutation check).

Keep every test hermetic and deterministic: inject clocks and seeded RNG, isolate state and filesystem, replace sleeps with observable conditions, avoid network and order dependence, and never assert on unordered collection order or copy flaky patterns from neighboring tests.

Cover one coherent behavior per test and name it for the scenario and expected outcome, avoiding assertion roulette so any failure pinpoints what broke without reading the test body.
