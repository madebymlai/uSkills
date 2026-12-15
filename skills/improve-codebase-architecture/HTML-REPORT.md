# HTML Report Format

Write report JSON and compile with sibling `render.mjs` (validates schema, injects into `template.html`, writes one self-contained HTML file in OS temp dir).

## Compile and open

Run `render.mjs` from this dir (`-` for stdin, or file path). It validates IDs, edges, enums, and node budgets, writes `<tmpdir>/architecture-review-<timestamp>.html`, and prints the path:

```sh
node <skill-dir>/render.mjs - <<'EOF'
{ ...report json... }
EOF
```

On error, fix reported paths and rerun. Open the file (`xdg-open`, `open`, or `start`) and print its absolute path.

## Report JSON schema

```json
{
  "repo": "org/repo",
  "date": "YYYY-MM-DD",
  "scope": {
    "summary": "Optional: set only when scoped to an area or user direction.",
    "signals": ["hotspot or change-coupling signal from git log"]
  },
  "topRecommendation": {
    "candidateId": "must-match-a-candidate-id",
    "reason": "One sentence: top deepening and why."
  },
  "candidates": [
    {
      "id": "kebab-case-id",
      "title": "Short imperative naming the deepening",
      "strength": "strong | worth-exploring | speculative",
      "dependencyCategory": "in-process | local-substitutable | remote-owned | true-external",
      "problem": "One sentence: what hurts today.",
      "deepening": "One sentence: what changes.",
      "wins": ["Glossary gain (<=8 words each)"],
      "evidence": {
        "files": ["relative/path/to/file.ts"],
        "callers": "Optional: verified callers and call-site count.",
        "testingSeam": "Optional: how the deepened module is tested at its seam.",
        "explanation": "Optional: rationale, edge cases, migration caveats (blank lines split paragraphs)."
      },
      "diagram": {
        "type": "graph | layers | mass | sequence",
        "before": { "summary": "Optional Before hover note.", "...": "..." },
        "after": { "summary": "Optional After hover note.", "...": "..." }
      }
    }
  ]
}
```

Include 1 to 5 verified candidates ranked by leverage. Use exact `dependencyCategory` values from [DEEPENING.md](DEEPENING.md).

## Choosing a diagram type

Match diagram type to the structural claim; pick for clarity, never variety.

### `graph`: dependencies, seam leakage, call-graph collapse, test surface

`elkjs` compound boxes + orthogonal routing. Default `direction`: `"TB"` (`"LR"` only for 3-4 node chains). Max 24 nodes/side (prefer 4-10).

- Node `kind`: `caller`, `module`, `shallow`, `deep`, `seam`, `adapter`, `external`, `test`, `internal`.
- Collapse: nest faded `internal` nodes in `deep.children`.
- Cross-panel links: reuse `id` for kept modules, or set `absorbedInto: "<after-node-id>"` on absorbed `before` modules.
- Edge `kind`: `call` (default), `leak` (red), `seam`, `adapter`, `test`; optional int `step` for order.

```json
"before": {
  "direction": "TB",
  "nodes": [
    { "id": "caller", "label": "HTTP Routes", "subtitle": "7 callers", "kind": "caller" },
    { "id": "handler", "label": "OrderHandler", "kind": "shallow", "absorbedInto": "intake" },
    { "id": "pricing", "label": "PricingClient", "kind": "external" }
  ],
  "edges": [
    { "from": "caller", "to": "handler", "label": "submit()", "step": 1 },
    { "from": "handler", "to": "pricing", "label": "quote()", "kind": "leak", "step": 2 }
  ]
},
"after": {
  "direction": "TB",
  "nodes": [
    { "id": "caller", "label": "HTTP Routes", "subtitle": "7 callers", "kind": "caller" },
    {
      "id": "intake",
      "label": "OrderIntake",
      "subtitle": "submit(draft) -> Order",
      "kind": "deep",
      "children": [
        { "id": "val", "label": "validation", "kind": "internal" },
        { "id": "store", "label": "persistence", "kind": "internal" }
      ]
    },
    { "id": "port", "label": "PricingPort", "subtitle": "seam", "kind": "seam" }
  ],
  "edges": [
    { "from": "caller", "to": "intake", "label": "submit(draft)", "step": 1 },
    { "from": "intake", "to": "port", "label": "quote()", "kind": "seam", "step": 2 }
  ]
}
```

### `layers`: layered pass-through shallowness

For stacked forwarding wrappers. Sides take optional `caller`, optional `target`, `layers[]` (`name`, `role`, `kind`: `shallow | deep | seam | adapter | module`, optional `file`, optional `absorbed: string[]` on `deep`).

### `mass`: interface nearly as wide as implementation

For thin logic behind many flags, invariants, or ordering rules. Sides take `modules[]` (1-4): `name`, `kind` (`shallow | deep | module`), `interface: string[]` (caller-visible obligations), `implementation: string[]` (hidden responsibilities).

### `sequence`: chatty multi-hop round-trips

For repeated fine-grained hops collapsing into one call. Sides take `participants[]` (2-7: `id`, `label`, optional `subtitle`, `kind`) and `steps[]` (`from`, `to`, `label`, optional `kind`: `call | return | leak | seam`, optional `note`). Self-calls (`from === to`) render as internal loops.

## Tone and vocabulary

Keep prose sparse; let diagrams carry structure. Use exact [DEEPENING.md](DEEPENING.md) terms: `module`, `interface`, `implementation`, `depth`, `deep`, `shallow`, `seam`, `adapter`, `leverage`, `locality`.

Phrase wins in glossary terms (*"Locality: pricing rules stay in one module"*, *"Leverage: one interface serves 7 call sites"*, *"Interface shrinks; implementation absorbs 4 wrappers"*), not generic praise.
