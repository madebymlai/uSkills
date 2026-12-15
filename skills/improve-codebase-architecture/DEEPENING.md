# Deepening

Vocabulary and dependency rules for deepening shallow modules into deep ones.

## Glossary

Use these terms instead of "component," "service," "API," or "boundary":

- Module: unit with interface and implementation (function, class, package, or slice).
- Interface: all a caller must know (signature, invariants, ordering, errors, config, perf).
- Implementation: code body inside a module.
- Depth: behavior exercised per unit of interface learned.
- Seam: where a module's interface lives and behavior can alter without editing there.
- Adapter: concrete piece at a seam satisfying an interface.
- Leverage: capability callers get per unit of interface learned.
- Locality: change, bugs, knowledge, and tests concentrating in one place.

## Dependency categories

Classify candidate dependencies to set seam testing:

- In-process (pure logic, in-memory state, no I/O): always deepenable; merge and test via the new interface, no adapter.
- Local-substitutable (local stand-ins like PGLite or in-memory FS): deepenable if a stand-in exists; test with it. Keep seam internal, no external port.
- Remote but owned (your networked services): define a port at the seam; HTTP/gRPC/queue in prod, in-memory adapter in tests.
- True external (unowned third-party services): inject as a port; mock adapter in tests.

## Seam discipline

- One adapter is a hypothetical seam; two is real. Add a port only when two adapters are justified (e.g. prod and test).
- Internal seams stay internal: keep implementation-only seams private, off the external interface.

## Testing strategy: replace, don't layer

- Delete old shallow unit tests once deepened interface tests exist.
- Test through the interface on observable outcomes so tests survive internal refactors.
