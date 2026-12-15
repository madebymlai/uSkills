---
name: prototype
description: Throwaway prototype for one design question. Use to test a state model/logic or explore parallel UI directions.
---

# Prototype

Embody one open design question in throwaway code so you observe the answer instead of guessing.

## Pick a branch

Route by question (ask whoever dispatched you if unclear; if unreachable, match nearby code and state the assumption at the top):

- State transitions, business rules, data shape, API feel: read [LOGIC.md](LOGIC.md) (single HTML file over a pure functional core).
- Layout, hierarchy, interaction design: read [UI.md](UI.md) (parallel, structurally distinct UI variants on one switchable route).

## Shared guardrails

Display the design question and assumptions at the top; expose open ambiguities instead of silently inventing policy.

Keep it disposable: no tests, abstractions, persistence, or defensive error handling past runnable. Keep state in memory and stub all writes/mutations; if persistence is the question, isolate it in an obviously named scratch store.

Put prototype code beside its target module/route, follow repo conventions, and name it clearly as a prototype so nothing enters production imports. Start in one step (double-click HTML for logic; repo dev command for UI).

Never promote throwaway code to production. Once settled, move the decision into clean production code (or lift and test-drive the validated pure core) and delete all throwaway files.
