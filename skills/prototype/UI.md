# UI Prototype

Parallel, structurally distinct UI variants mounted on one switchable route so the user compares real options in context, picks or combines elements, and discards the rest.

## Workflow

1. Anchor in context first. Prefer hosting the variants inside the existing page or flow (preserving real chrome, navigation, density, and read-only data) so designs are judged against real constraints rather than in a vacuum. Create a dedicated throwaway route (following existing routing conventions and clearly marked as a prototype) only when no existing surface can plausibly host it.
2. Commit the exploration plan before writing UI code: pick 3 variants by default (cap at 5) and specify distinct structural directions up front across orthogonal design axes (layout topology, information hierarchy, primary affordance, and interaction flow). Stratifying directions before coding counters distributional convergence and design fixation.
3. Build each variant independently from its committed direction rather than iterating or reskinning the first draft. Keep each variant decoupled from the others (share only outer host data/chrome, not layout wrappers) so variants can freely disagree on structure.
4. Stay inside the repository's real styling system, design tokens, and existing component primitives (avoiding shadow code or invented styling stacks), while stubbing all write actions and mutations so exploration cannot affect real state.
5. Wire the variants behind a `?variant=` URL search parameter (so every option is linkable and reload-stable) and a shared dev-only floating switcher bar gated out of production builds. Include previous/next controls, the active variant key and short direction label, and left/right arrow key cycling that ignores focused text inputs; style it clearly outside the design under evaluation.
6. Surface the URL and variant keys for review. Once a direction wins (or parts from multiple variants are combined), rewrite the final design cleanly in production code and delete all losing variants, throwaway routes, and the switcher.
