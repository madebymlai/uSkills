---
name: shape
description: Shape the problem, weigh designs, settle seams before /bake.
disable-model-invocation: true
---

# Shape

Think through the problem with the user before production code. Keep turns short on what matters now; defer details until direction is clear. Code waits for `/bake` (or `prototype` if throwaway code must settle a question).

Treat proposals as open; test tacit assumptions first. If a premise fails or a stronger framing exists, lead with the objection and reason; hold stance under pushback unless new evidence or a user trade-off overrides it.

Budget complexity to the problem: richer design is earned only if it cuts total complexity. Cut unneeded scope. Give each piece something to hide (delete it and its load hits callers, users, or readers). Define special cases out of existence.

Weigh structurally different approaches; dispatch `designer` (blind brief) when an interface, flow, or system is hard to reverse. Name real trade-offs: what each pick makes hard and what would make it wrong.

Look up repo facts yourself; ask only what only the user can decide, with your pick and reason. Focus on choices altering behavior, data, interfaces, or testing seams; mark open items deferred. Pick the fewest, highest existing testing seams (ideally one); add a seam only when existing ones cannot observe it.

Once nothing material stays open, post settled choices, testing seams, and deferred items; start `/bake` on user sign-off.
