---
name: improve-codebase-architecture
description: Scan a codebase for high-leverage deepening refactors and render verified candidates as an HTML report.
disable-model-invocation: true
---

# Improve Codebase Architecture

Find structural friction; propose high-leverage deepening refactors turning shallow modules deep for testability and AI navigability.

Read [DEEPENING.md](DEEPENING.md) first; use its exact vocabulary, dependency categories, and seam rules.

## Process

### 1. Scope via hotspots and change coupling

Deepen where code churns and hurts to read (YAGNI): skip simple churning files and complex untouched files.

- If the user named a target (module, subsystem, pain point), scope there.
- Else mine `git log --name-only` across app and test code for hotspots (high churn + nesting/branching/size) and change coupling (files across modules co-changing repeatedly). Widen only if history shows no hotspot.

### 2. Scout and verify candidates

Dispatch `scout` to trace scoped seams, definitions, callers, tests, and call sites for friction:

- Shallow pass-throughs and classitis: modules failing the deletion test (deleting shrinks complexity instead of spreading it) or forcing hops across tiny wrappers.
- Branch and mode sprawl: ad-hoc booleans, nullable modes, or special cases removable via a cleaner state model, pulling complexity down, or defining errors out of existence.
- Seam leakage and wrong ownership: feature logic in shared paths, co-changing files split across bad seams, or bespoke duplicates of a canonical module.
- Weak contracts: casts, needless optionality, silent fallbacks hiding invariants, or non-atomic flows leaving partial state.
- Test friction: pure helpers split out just for unit tests while bugs hide in wiring, or code untestable at its external interface.

Seek reframings that delete whole branches, modes, or layers. Apply a strict materiality gate: re-open cited callers and tests to confirm no caller depends on changed behavior, and verify the new structure deletes more complexity than it adds. Reject complexity relocation, line-count chasing, style tweaks, or speculative abstractions where direct code is clearer.

Gate: at most 3 to 5 verified, high-conviction candidates ranked by leverage (or report nothing cleared the bar and stop).

### 3. Present candidates as an HTML report

Read [HTML-REPORT.md](HTML-REPORT.md), write verified candidates as schema-valid JSON, compile via sibling `render.mjs` into `<tmpdir>/architecture-review-<timestamp>.html` (nothing in repo). Open it (`xdg-open`, `open`, or `start`) and print its absolute path.

Stop after opening; leave interface design for `/shape` once the user picks a candidate.
