# Skill mechanics

Skill-specific branch of [`writing-for-agents`](SKILL.md): frontmatter, invocation choice, and router skills.

## Invocation

Choose between the two loads:

- Model-invoked (omit `disable-model-invocation`): keeps `description` always loaded as a top-level context pointer, enabling autonomous agent discovery, cross-skill invocation, and direct user invocation. Write a model-facing pointer carrying the trigger branches per `SKILL.md`. All-reference model-invoked skills also serve as shared reference other skills can invoke.
- User-invoked (`disable-model-invocation: true`): strips `description` from agent reach, costing zero context load in exchange for human cognitive load (neither the agent nor other skills can fire it). Write `description` as a one-line human summary with trigger lists stripped.

Default to user-invoked when a skill only ever fires by hand; pay model-invocation's context load only when the agent or another skill must reach it. Shared reference needed by two user-invoked skills cannot live in either: push it to a plain external file both point to.

## Splitting by invocation

Split off a model-invoked skill only when a distinct leading word you actually use in prompts should trigger it independently, or another skill must reach it, earning its permanent context load.

## Router skills

When user-invoked skills multiply past what a human can remember, add one user-invoked router skill listing each skill and when to reach for it. It only hints: user-invoked skills have no agent-visible description, so only the human can fire them.
