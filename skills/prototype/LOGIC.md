# Logic Prototype

A self-contained HTML file that lets engineers and non-developers drive a state model firsthand to expose flaws in the mental model before writing production code.

## Workflow

1. Write the design question and any unverified assumptions at the top of the page so a reviewer can verify what is being tested without reading code.
2. Build the logic as a pure functional core in one self-contained `<script>` block (explicit state, pure transitions, invariants, and rejection reasons; no DOM, I/O, wall-clock time, or randomness). Choose the cleanest representation for the domain so the core can later be lifted and test-driven in production.
3. Wrap the core in a humble HTML/CSS/JS shell in the same single file (no framework, bundler, or server; double-click runnable) connected only through event and state bindings. Present everything in ubiquitous domain language rather than code terms, using realistic domain data and restrained, low-polish visuals so attention stays on behavior.
4. Surface full visibility of system status on every action: render current state as readable labeled fields with what just changed highlighted, show which actions are currently enabled versus disabled or rejected (with the domain reason), and keep a compact transition trace so mode confusion surfaces immediately.
5. Provide both free-play controls for every action (including actions that should be illegal in the current state) and tabbed, resettable guided walkthroughs. Pair the happy path with sneak paths: illegal transitions, duplicate actions, boundary inputs, cancellation/reactivation sequences, and failure recovery.
6. Hand over the file path (or open it). When the question is settled, carry the validated model into production code and delete the throwaway HTML shell.
