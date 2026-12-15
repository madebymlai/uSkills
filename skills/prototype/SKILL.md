---
name: prototype
description: Throwaway prototype for an open design question. Use to feel out a state model or business logic, or explore parallel UI directions.
---

# Prototype

A throwaway prototype embodies one open design question so you can observe the answer instead of guessing on paper.

## Pick a branch

Route by the question being settled (ask whoever dispatched you if genuinely ambiguous; if unreachable, match the surrounding code and state the assumption visibly in the prototype):

- State transitions, business rules, data shape, or API feel: read [LOGIC.md](LOGIC.md) and build a single shareable HTML file over a pure functional core.
- Layout, information hierarchy, or interaction design: read [UI.md](UI.md) and build parallel, structurally distinct UI variants on one switchable route.

## Shared guardrails

State the design question and any assumptions you had to make visibly at the top of the prototype; surface open product ambiguities instead of silently inventing policy.

Keep the artifact strictly disposable: omit tests, abstractions, persistence, and defensive error handling beyond what makes it runnable. Keep state in memory and stub every write or external mutation; if persistence itself is the question, isolate it in an obviously named scratch store.

Place prototype code beside the module or route it informs, obeying existing project conventions and naming it clearly as a prototype so nothing mixes with production imports. Make starting it a one-step action (double-click HTML for logic; the project's existing dev command for UI).

Never promote throwaway prototype code directly to production. Once the question is settled, carry the decision into production code written under normal engineering discipline (or extract and test-drive the validated pure core) and delete all throwaway files.
