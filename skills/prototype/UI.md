# UI Prototype

Parallel, structurally distinct UI variants on one switchable route so the user compares options in context, picks or merges parts, and deletes the rest.

## Workflow

1. Anchor in context first: mount variants in the existing page/flow (real chrome, nav, density, read-only data) instead of a vacuum. Add a clearly named throwaway route (repo conventions) only if no host fits.
2. Plan before coding: 3 variants by default (max 5), stratifying distinct structural directions up front across orthogonal design axes (layout topology, information hierarchy, primary affordance, interaction flow) to defeat distributional convergence and design fixation.
3. Build each variant independently from its direction, never reskinning draft one. Keep variants decoupled (share only host data/chrome, never layout wrappers).
4. Use the repo's real styling system, design tokens, and component primitives (no shadow code or new stacks); stub all writes/mutations so exploration never changes real state.
5. Wire variants via `?variant=` (linkable, reload-stable) and a shared dev-only floating switcher gated out of prod builds: prev/next, active variant key + short direction label, left/right arrow cycling ignoring focused text inputs, styled clearly outside the design.
6. Share the URL and variant keys. Once settled, rewrite the winner cleanly in production code and delete losing variants, throwaway routes, and the switcher.
