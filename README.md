<!-- markdownlint-disable-next-line MD041 -->
<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/assets/banner-dark.svg">
    <source media="(prefers-color-scheme: light)" srcset="docs/assets/banner-light.svg">
    <img src="docs/assets/banner-dark.svg" alt="μSkills" width="520">
  </picture>
</p>

## Introduction

μSkills (*micro skills*) is a small collection of focused skills and subagents for coding agents, packaged once for **Antigravity**, **Claude Code**, and **Pi**.

As models get more capable, heavy multi-stage agent frameworks and permanent spec pipelines get in the way more than they help. μSkills takes the opposite bet: keep every skill small, single-purpose, and sharp. A good micro skill does not lecture the model on basics it already follows; it targets one specific failure mode, states clear triggers and stopping criteria, and stays out of context until it is actually needed.

Everything here is working material shaped in day-to-day engineering on demanding codebases: systems code, multi-module refactors, test-heavy trading infrastructure, and hard debugging sessions. Each skill exists because a real failure kept recurring: writing production code before tacit assumptions were tested, writing tests that mirror implementation details, losing coherence mid-refactor in a crowded context window, or turning review feedback into unexamined scope creep.

Use the whole set as a lightweight rhythm (`shape` into `bake`, backed by on-demand skills and five focused subagents), or borrow a single skill into your own workflow.

## Core workflow

Most day-to-day work runs through two commands:

1. **[`/shape`](skills/shape/SKILL.md)**: Think through the problem before writing production code. Tests tacit assumptions, weighs genuinely different designs, and settles choices and testing seams into a short brief.
2. **[`/bake`](skills/bake/SKILL.md)**: Take that brief into an isolated git worktree, pick the execution mode (`sliced`, `isolated`, or `direct`) from seams, file count, and window weight, run checks and blind review, and land it.

## Auxiliary skills

| Skill | What it does |
| :--- | :--- |
| [`/improve-codebase-architecture`](skills/improve-codebase-architecture/SKILL.md) | Find shallow modules and render before/after HTML reports |
| [`/handoff`](skills/handoff/SKILL.md) | Save task state outside the repo for a fresh session |
| [`tdd`](skills/tdd/SKILL.md) | Seam-level tests derived outside the implementation |
| [`diagnosing-bugs`](skills/diagnosing-bugs/SKILL.md) | Minimal repro, falsifiable hypotheses, mechanism before edits |
| [`prototype`](skills/prototype/SKILL.md) | Throwaway code to settle a state-model or UI question |
| [`writing-for-agents`](skills/writing-for-agents/SKILL.md) | Write concise skills and `AGENTS.md` without bloat |

## Subagents

| Agent | Role |
| :--- | :--- |
| `scout` | Read-only codebase recon to locate files, symbols, and flows |
| `designer` | Interface and system design proposals with throwaway spikes |
| `worker` | Scoped end-to-end implementation following `tdd` |
| `reviewer` | Blind diff review over `base..HEAD` reporting concrete defect triggers |
| `researcher` | Sourced web research returning conclusions first with citations |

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
