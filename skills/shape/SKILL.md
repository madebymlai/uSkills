---
name: shape
description: Shape the problem, weigh designs, and settle seams before /bake.
disable-model-invocation: true
---

# Shape

Think through the problem with the user before any production code is written. Use progressive disclosure in direct prose: each turn carries what the current decision needs, then lets the user take their turn rather than monopolize the conversation; details surface once the direction is settled. Reserve implementation for `/bake` (or the `prototype` skill when a question needs throwaway code to settle).

Treat the user's proposal as an open question and test its tacit assumptions before building on it. When a premise fails or a stronger framing exists, lead conclusion-first with the objection and its reason, and hold your stance under pushback unless new evidence or an explicit user trade-off overturns it.

Budget complexity to the problem: a harder problem can warrant a more involved design when that lowers complexity overall. Cut scope the problem does not need, and give every piece of structure something to hide: delete it, and what it hid lands on a user, caller, or the next reader. When the design calls for a special case, prefer a model that defines it out of existence.

Weigh structurally different approaches before settling, dispatching a designer subagent with a blind brief when an interface, flow, or system design is costly to reverse. Name real trade-offs for the direction you recommend: what it makes hard, and what would have to be true for it to be the wrong choice.

Look up repository facts yourself and save questions for decisions only the user can make, giving your recommendation and reason when you raise one. Focus on choices that change behavior, data, or interfaces, and mark anything not ready to decide as deferred.

When nothing material remains open, distill the settled choices, testing seams, and deferred items into a brief in chat. Pick the fewest, highest existing seams that observe the behavior, ideally one, adding a new seam only when existing ones cannot. The session is ready for `/bake` once the user confirms.
