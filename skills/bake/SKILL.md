---
name: bake
description: Turn intent or a shaped brief into verified, reviewed code.
disable-model-invocation: true
---

# Bake

Turn chat context, a prompt, a handoff, or a `beads` id into verified, reviewed code.

1. Confirm behavior and testing seams; settle open behavior, data, or interface choices with the user before editing.
2. Create a topic branch from the current branch in its own git worktree; leave the main checkout untouched.
3. Print one line with seams, file count, window weight, and first matching mode, then run it:
   - `sliced`: disjoint vertical slices worth parallel worktrees, or a wide multi-file sweep. Read [`SLICING.md`](SLICING.md) and run the frontier.
   - `isolated`: heavy/compacted window or churny edit-verify loop. Dispatch `worker` in the topic worktree.
   - `direct`: light window and short loop. Edit in the topic worktree (load `tdd`).
4. Run all checks green in the topic worktree. For non-trivial changes (logic, state, interfaces, multi-slice), run a fresh `reviewer` (blind brief: `base..HEAD` and intent). Triage all findings into a closed docket (`FIX` / `WONTFIX`); fix every `FIX` in one pass, re-run `reviewer` over those fixes, and stop to report if defects remain.
5. Land per repo flow (PR from worktree, or local merge from main checkout), delete temp worktrees and merged/pushed branches, close run `beads` items, and report what landed, what ran green, and what review/workers flagged (or why review was skipped).
