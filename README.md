# uSkills

Portable coding-agent skills and subagents packaged for **Antigravity**, **Claude Code**, and **Pi** from one repository.

## What's inside

### Skills (`skills/`)

Shared verbatim across all three harnesses (`agentskills.io` format):

- **User-invoked:**
  - `shape` — think through a problem, test assumptions, weigh designs, and distill a settled brief before production code.
  - `bake` — turn raw intent or a shaped brief into verified, reviewed, delivered code in a topic worktree (`sliced`, `isolated`, or `direct`).
  - `handoff` — write a fresh-session handoff file outside the workspace.
  - `improve-codebase-architecture` — identify shallow modules, propose deepening refactors, and render interactive before/after HTML reports.
- **Model-invoked:**
  - `tdd` — seam-level test-first work when the same agent writes test and code.
  - `diagnosing-bugs` — reproduce, instrument, bisect, and fix hard bugs.
  - `prototype` — build throwaway code to settle a design question.
  - `writing-for-agents` — principles for writing skills, `AGENTS.md`, and docs consumed by agents.

### Subagents

Identical role prompts across all three harnesses, with per-harness frontmatter (tool names and model specs differ by harness):

- `scout` — fast read-only codebase recon.
- `designer` — interface, flow, and system design proposals (read-only + shell bench).
- `worker` — end-to-end implementation inside a scoped brief.
- `reviewer` — blind diff review returning concrete defect triggers.
- `researcher` — sourced web research on questions the repository cannot answer.

Directory layout:
- `agents/` — Antigravity subagents (auto-discovered by Antigravity at plugin root).
- `agents-claude/` — Claude Code subagents (referenced by `.claude-plugin/plugin.json`).
- `agents-pi/` — Pi subagents (declared in `package.json` under `pi.subagents.agents`).

## Install

### Antigravity

```sh
agy plugin install https://github.com/madebymlai/uSkills
```

For live local edits, symlink `~/.gemini/config/plugins/uskills` to a local checkout instead.

### Claude Code

```text
/plugin marketplace add madebymlai/uSkills
/plugin install uskills@uskills
```

### Pi

```sh
pi install git:github.com/madebymlai/uSkills
```

Pi loads `skills/` natively; subagents in `agents-pi/` are discovered by any Pi subagent extension that reads `pi.subagents.agents` from installed packages (`pi-subagents`, `@tintinweb/pi-subagents`, or `interactive-subagents`).

### Skills only (`npx skills`)

```sh
npx skills add madebymlai/uSkills
```

## Verify

```sh
node --test tests/*.test.mjs
agy plugin validate .
claude plugin validate .
```

## License

MIT — see [LICENSE](LICENSE).
