# Logic Prototype

One self-contained HTML file letting engineers and non-developers drive a state model firsthand to expose mental-model flaws before production code.

## Workflow

1. Show the design question and unverified assumptions at the top so reviewers see what is tested without reading code.
2. Put all logic in a pure functional core in one `<script>` block (explicit state, pure transitions, invariants, rejection reasons; no DOM, I/O, clock, or RNG) so it lifts into test-driven production code.
3. Wrap it in a humble HTML/CSS/JS shell in the same file (no framework, bundler, or server; double-click runnable) wired via event and state bindings only. Use ubiquitous domain language, realistic domain data, and low-polish visuals so focus stays on behavior.
4. Show visibility of system status on every click: readable labeled state with changes highlighted, enabled vs. disabled/rejected actions (with domain reason), and a compact transition trace so mode confusion surfaces immediately.
5. Add free-play buttons for every action (including illegal ones) plus tabbed, resettable walkthroughs pairing the happy path with sneak paths (illegal transitions, duplicates, boundaries, cancel/reactivate, failure recovery).
6. Hand over or open the file. Once settled, move the validated model to production code and delete the HTML shell.
