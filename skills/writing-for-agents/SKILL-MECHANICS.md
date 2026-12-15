# Skill mechanics

Skill branch of [`writing-for-agents`](SKILL.md): frontmatter, invocation, and routers.

## Invocation

Pick a load:

- Model-invoked (omit `disable-model-invocation`): keeps `description` always loaded as a top-level pointer for agent discovery, cross-skill calls, and direct user calls. Write a model-facing pointer with trigger branches per `SKILL.md`. All-reference model-invoked skills also hold shared reference other skills invoke.
- User-invoked (`disable-model-invocation: true`): hides `description` from agents; zero context load, spends human cognitive load (only humans can call it, never agents or skills). Write a one-line human summary with triggers stripped.

Default to user-invoked when fired only by hand; pay context load only when agents or other skills must reach it. Shared reference for two user-invoked skills goes in a plain external file both point to.

## Splitting by invocation

Split off a model-invoked skill only when a distinct prompt leading word should trigger it alone, or another skill must reach it, earning permanent context load.

## Router skills

When user-invoked skills outgrow human memory, add one user-invoked router listing each skill and when to use it. It only hints: user-invoked skills have no agent-visible description, so only humans fire them.
