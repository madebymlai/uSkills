---
name: writing-for-agents
description: Writing docs for agents. Use when creating or editing skills, AGENTS.md, or CLAUDE.md.
---

Reference for any agent-read doc (skill, `AGENTS.md`/`CLAUDE.md`, pointed-to doc). Packaging differs; the levers making the agent's _process_ predictable are the same. For skill frontmatter, invocation, and routers, read [`SKILL-MECHANICS.md`](SKILL-MECHANICS.md).

## Context pointers and the two loads

Every doc spends context load (always-loaded tokens/attention per turn: `AGENTS.md`, model-invoked descriptions) or cognitive load (human remembering what exists and when to call it). Spend cognitive load only where human judgment matters. Pointers cap context load at one line; unpointed docs ride wholly on cognitive load.

A context pointer names out-of-context material and when to load it. Its _wording_, not target, sets trigger reliability: if a must-have doc misfires, sharpen the pointer first; inline only if sharpening fails. Prune always-loaded pointers hardest: front-load the leading word, state what it is plus one trigger per distinct branch (collapse synonyms), cut identity the body carries.

## Information hierarchy and splitting

Docs mix steps (ordered actions) and reference (on-demand rules/facts). Place each item on its rung: in-file steps, in-file reference (flat peer-sets are fine), or disclosed reference (sibling/external files behind pointers, loaded on trigger).

Use progressive disclosure to protect top legibility and keep reference from burying steps (a variance lever, not just token savings). Branching test: inline what all branches need; disclose branch-only reference behind pointers.

Co-locate a concept's definition, rules, and caveats under one heading instead of scattering them (distinct from duplication: repeating one meaning across sites). Cure sprawl (too long even when every line is live and unique) via disclosure or splitting.

Split only when earned: by sequence when visible post-completion steps pull premature completion on the current step (beware merging sequences for the same reason), or by invocation for skills ([`SKILL-MECHANICS.md`](SKILL-MECHANICS.md)).

## Steps and completion criteria

End every step on a checkable, exhaustive completion criterion.

Sharpen clarity so done vs. not-done is binary ("understanding reached" pulls premature completion toward steps ahead). Defend in order: tighten the bound first; only if irreducibly fuzzy _and_ rushing occurs, hide later steps across a real context boundary (handoff or subagent; inline calls clear nothing).

Raise demand so thorough legwork lives in the bound ("every modified model accounted for" > "produce a change list"). Put exhaustiveness bars on flat reference too ("every rule applied").

## Leading words and finding the wording

A leading word is a concept already in pretraining (_seam_, _red_, _tight_, _tracer bullets_). Repeat it as a token, never a sentence, to anchor execution in body/flat reference and invocation across prompts, docs, and code. The name outweighs prose around it; never coin jargon (wastes definition tokens and gets skipped). Collapse restatements and fuzzy gates into sharp leading words ("fast, deterministic, low-overhead" -> _tight_; "a loop you believe in" -> _red_).

Prompt the positive target for generation: lexical bans ("don't think of an elephant") prime the banned concept. Reserve bans for hard scope/action guardrails you cannot phrase positively, paired with the positive target.

Phrasing variance beats task difficulty; inside confidence does not predict survival. Treat first phrasing as a draft: search wide before narrow, describing the failure without naming expected sources (avoiding confirmation bias), then adopt the recurring domain term (_tautological test_, _over-editing_, _seam_) over paraphrases.

## Phrasing and rule budgets

State each rule in one plain sentence carrying name and firing condition; skip bold heading + definition + trigger splits.

Plain sentences beat markup (tags, caps, bold). Number true sequences only; numbering independent rules implies order and lower priority for later items.

Cut verbatim code/layout templates from exploratory docs; snippets cause surface anchoring and template propagation.

Count rules, not just words: adherence drops past ~40 simultaneous instructions. Split or run a separate pass instead of polishing one dense page.

## Pruning

Keep each meaning in a single source of truth so edits stay one-place and no rule outranks its tier (unlike leading words, which repeat a token, never a definition).

Use the environment as truth: skip cheap lookups (`package.json`, configs, directory layout, `--help`). Record only unwritten conventions, rationale, and hidden gotchas.

Prune for relevance on every edit: cut exposition, disclosable branches, and stale lines before sediment settles.

Hunt no-ops line by line against model defaults: test by running, not debate; delete failing lines whole. Grade leading words the same way, upgrading weak ones (_be thorough_ -> _relentless_).
