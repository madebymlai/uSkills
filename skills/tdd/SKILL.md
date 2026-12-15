---
name: tdd
description: TDD for logic, state, or public interface changes. Use before implementing to write spec-derived tests at public seams and run red-green-refactor.
---

# Test-Driven Development

Write tests from the spec at public seams before implementing; code-exposed tests inherit the implementation's bugs.

## The loop

1. Work from the public API seams already agreed in the brief or conversation; only when seams are unnamed or contract behavior is ambiguous, ask whoever dispatched you before writing tests (proposing candidate seams with what each catches and misses). Locate existing tests covering the files you touch, and draft a short test list of scenarios and edge cases from the spec without horizontal slicing.
2. Pull one vertical slice from the test list and write a single failing test at the seam with an independent oracle. Run it before implementing and quote the failure output proving it is red for the right reason: missing behavior or an assertion mismatch, not a syntax, import, type, or fixture error.
3. Write the minimal implementation that turns the slice and affected existing tests green, without implementing ahead for unwritten items on the test list.
4. On green, refactor duplication or awkward structure with test files untouched; a behavior-preserving refactor breaking a test exposes a change-detector test to rewrite at the seam. Repeat from step 2 until the test list is cleared.

## Guardrails

Never weaken an assertion, skip or delete a test, or special-case test inputs to reach green. When an existing or spec-backed test blocks you, stop and report the contradiction; revise a newly written test only when the spec itself proves its oracle was wrong.

Derive every test oracle from the spec, pre/post-conditions, invariants, worked examples, or captured samples rather than helpers or transforms in the code under test, which create tautological or bug-validating tests. Pair examples with property or invariant checks when behavior spans a wide input space.

Use state testing at public API seams rather than inspecting private state, internal call sequences, unpromised shapes, exact error prose, or mere type and property existence, which create brittle change-detector tests and overspecification.

Follow the test-double fidelity ladder (real implementations first, fakes second, stubs or mocks only at unowned external or non-deterministic boundaries) and avoid interaction testing on stubs or internal collaborators.

Keep assertions unconditional and specific (no branches guarding assertions, no assertion-free or truthy-only checks) to prevent rotten green tests; on critical logic, verify a deliberate fault in the implementation turns the test red (a mutation check).

Keep every test hermetic and deterministic: inject clocks and seeded RNG, isolate state and filesystem, replace sleeps with observable conditions, avoid network and order dependence, and never assert on unordered collection iteration order or copy flaky patterns from neighboring tests.

Cover one coherent behavior per test and name it for the scenario and expected outcome, avoiding assertion roulette so any failure pinpoints what broke without reading the test body.
