<!-- markdownlint-disable-next-line MD041 -->
<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/assets/banner-dark.svg">
    <source media="(prefers-color-scheme: light)" srcset="docs/assets/banner-light.svg">
    <img src="docs/assets/banner-dark.svg" alt="uSkills" width="520">
  </picture>
</p>

## Introduction

uSkills (*micro skills*) is a small collection of focused skills and subagents for coding agents, packaged once for **Antigravity**, **Claude Code**, and **Pi**.

As models get more capable, heavy multi-stage agent frameworks and permanent spec pipelines get in the way more than they help. uSkills takes the opposite bet: keep every skill small, single-purpose, and sharp. A good micro skill does not lecture the model on basics it already follows — it targets one specific failure mode, states clear triggers and stopping criteria, and stays out of context until it is actually needed.

Everything here is working material shaped in day-to-day engineering on demanding codebases — systems code, multi-module refactors, test-heavy trading infrastructure, and hard debugging sessions. Each skill exists because a real failure kept recurring: writing production code before tacit assumptions were tested, writing tests that mirror implementation details, losing coherence mid-refactor in a crowded context window, or turning review feedback into unexamined scope creep.

Use the whole set as a lightweight rhythm (`shape` into `bake`, backed by on-demand skills and five focused subagents), or borrow a single skill into your own workflow.

## The skills

### Workflow commands (user-invoked)

These stay completely out of context until you call them by name:

- **[`shape`](skills/shape/SKILL.md)** — Think through a problem before production code is written. Tests tacit assumptions, pushes back conclusion-first when a premise fails, looks up repository facts directly, weighs genuinely different designs (dispatching `designer` or throwaway `prototype` code when a choice is costly to reverse), and distills settled choices and testing seams into a short brief.
- **[`bake`](skills/bake/SKILL.md)** — Take a task from chat, a prompt, a handoff file, or `beads` to verified, reviewed, landed code inside an isolated git worktree. Chooses execution mode from seams, file count, and window weight (`sliced` across parallel worktrees via [`SLICING.md`](skills/bake/SLICING.md), `isolated` in a fresh worker, or `direct` in place), then runs blind review and closed-docket triage before landing.
- **[`improve-codebase-architecture`](skills/improve-codebase-architecture/SKILL.md)** — Survey a codebase for shallow modules, leakage, and change amplification, propose deepening refactors (guided by [`DEEPENING.md`](skills/improve-codebase-architecture/DEEPENING.md)), and render interactive before/after HTML architecture reports.
- **[`handoff`](skills/handoff/SKILL.md)** — Capture active task state, decisions, and next steps into a compact handoff file outside the repository so a fresh session can pick up cleanly.

### Micro skills (model-invoked)

Loaded progressively only when the task calls for them:

- **[`tdd`](skills/tdd/SKILL.md)** — Test-first discipline for when the same agent writes both test and implementation: pin behavior at public seams, derive expected values from outside the code under test, and avoid mocking internals.
- **[`diagnosing-bugs`](skills/diagnosing-bugs/SKILL.md)** — Structured diagnosis for hard bugs, intermittent failures, and performance regressions: build a tight red loop, narrow to a minimal repro, test falsifiable hypotheses, and confirm the mechanism before editing.
- **[`prototype`](skills/prototype/SKILL.md)** — Build throwaway code in isolation to answer a state-model, logic ([`LOGIC.md`](skills/prototype/LOGIC.md)), or UI ([`UI.md`](skills/prototype/UI.md)) question before committing to production structure.
- **[`writing-for-agents`](skills/writing-for-agents/SKILL.md)** — Principles for writing skills, `AGENTS.md`, and docs agents consume: context pointers, leading words, progressive disclosure, checkable completion criteria, and pruning no-ops.

## Subagents

Five small roles with clear boundaries, kept consistent across all three harnesses:

- **`scout`** — Fast read-only codebase recon to locate symbols, trace flows, and map unfamiliar modules before changes.
- **`designer`** — Interface, flow, and system design proposals with explicit trade-offs; read-only on the repo, with a shell bench for quick throwaway spikes.
- **`worker`** — End-to-end implementation strictly inside a brief, loading `tdd` when behavior or interfaces change and escalating rather than guessing when contracts are unclear.
- **`reviewer`** — Blind diff review over `base..HEAD` reporting concrete defects and the exact inputs or states that trigger them.
- **`researcher`** — Sourced web research for questions the repository cannot answer, returning conclusions first with inline citations.

## Install

### Antigravity

```sh
agy plugin install https://github.com/madebymlai/uSkills
```

### Claude Code

```text
/plugin marketplace add madebymlai/uSkills
/plugin install uskills@uskills
```

### Pi

```sh
pi install git:github.com/madebymlai/uSkills
```

Pi loads the skills natively; subagents are picked up automatically by any Pi subagent extension that reads `pi.subagents.agents` from installed packages.

### Skills only (`npx skills`)

```sh
npx skills add madebymlai/uSkills
```

## License

Released under the [MIT License](LICENSE). Use it as-is, fork it, or lift whichever skills fit your setup.
