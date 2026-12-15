# Multi-Window Slicing

Use when isolated windows beat one window. Cut into the fewest vertical slices (tracer bullets), each verifiable end to end in one fresh window. If a repo-wide change cannot stay green per slice, use expand-contract (add new beside old, migrate callers in green batches, delete old once unused).

1. File a `beads` epic plus one child per slice. Add `bd dep add` edges only where one slice gates another (shared contracts/prefactoring first) so `bd ready` exposes parallel work. Print `bd graph <epic-id> --compact` before launching workers.
2. If slices share unfamiliar code, send one `scout` to write notes outside the repo.
3. Run one `worker` per `bd ready` slice in parallel, each in its own worktree and branch off the topic branch (create worktrees first; pass path as cwd). Pass pointers only (epic id, ticket id, note path, topic tip) so workers read sources directly. Require each worker to commit and merge topic tip before reporting done.
4. As each worker finishes, merge its branch into the topic worktree, delete its slice worktree/branch, close its ticket, and launch newly `bd ready` slices. Unblock stuck workers before launching dependents.

Without `bd`, store slice graph and briefs in `mktemp -d` and pass paths.
