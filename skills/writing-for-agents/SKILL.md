---
name: writing-for-agents
description: Writing documents for agents. Use when creating or editing agent instructions, prompts, or reference docs.
---

Operational reference for any document an agent consumes (a skill, `AGENTS.md`/`CLAUDE.md`, or a pointed-to doc). Packaging differs; the levers that make an agent's _process_ predictable are the same. For skill frontmatter, invocation choice, and router skills, read [`SKILL-MECHANICS.md`](SKILL-MECHANICS.md).

## Context pointers and the two loads

Every document or pointer spends either context load (always-loaded tokens and attention paid on every turn, such as `AGENTS.md` or a model-invoked skill description) or cognitive load (the human acting as index, remembering what exists and when to invoke it). Spend cognitive load only where human judgment matters. Pointed-to material escapes context load down to its pointer line; unpointed material rides wholly on cognitive load.

A context pointer names out-of-context material and encodes when to reach it. Its _wording_, not its target, controls trigger reliability: when a must-have doc fires inconsistently, sharpen the pointer first and inline the material only if sharpening fails. Because always-loaded pointers cost every turn, prune them harder than bodies: front-load the leading word, state what the material is plus one trigger per genuinely distinct branch (collapsing synonyms), and cut identity the body already carries.

## Information hierarchy and splitting

Documents mix steps (ordered actions) and reference (on-demand rules or facts). Place every piece on the right rung of the ladder: in-file steps, in-file reference (flat peer-sets are fine, not a smell), or disclosed reference (sibling or external files behind context pointers, loaded only when triggered).

Use progressive disclosure to protect top-level legibility and stop reference from burying steps (a variance lever, not just token savings). Apply the branching test: inline what every branch needs, and push branch-specific reference behind pointers.

Within a file, co-locate each concept's definition, rules, and caveats under one heading rather than scattering them across headings (distinct from duplication, which repeats one meaning across sites). When a document suffers sprawl (too long even with every line live and unique), disclose reference behind pointers or split it.

Split a document only when the cut earns its added load: by sequence when visible post-completion steps tempt premature completion on the current step (beware merging sequences for the same reason), or by invocation for skills (see [`SKILL-MECHANICS.md`](SKILL-MECHANICS.md)).

## Steps and completion criteria

End every step on a completion criterion that is both checkable and exhaustive.

Sharpen clarity so done versus not-done is binary (a vague bound like "understanding reached" invites premature completion toward visible steps ahead). Defend in order: tighten the bound first; only if it is irreducibly fuzzy _and_ you observe rushing, hide later steps across a real context boundary (a handoff or subagent dispatch; an inline call clears nothing).

Raise demand so thorough legwork is latent in the wording ("every modified model accounted for" beats "produce a change list"). Apply exhaustiveness bars to flat reference too ("every rule applied").

## Leading words and finding the wording

A leading word is an established concept already in model pretraining (_seam_, _red_, _tight_, _tracer bullets_). Repeat it as a token, never as a restated sentence, to anchor execution in the body (and focus flat reference) and invocation across prompts, docs, and codebase. The name outweighs surrounding prose; never coin jargon, which spends definition tokens on a word the agent skips. Refactor multi-word restatements and fuzzy gates into sharp leading words ("fast, deterministic, low-overhead" -> _tight_; "a loop you believe in" -> _red_).

Prompt the positive target for generative behavior: lexical prohibitions ("don't think of an elephant") prime the forbidden concept. Reserve prohibitions for hard scope or action guardrails you cannot phrase positively, and pair them with the positive target.

Phrasing variance outweighs task difficulty, and confidence from the inside does not predict which wording survives. Treat your first phrasing as a draft and go find the canonical term: search wide before narrow, describing the failure or page you want without naming expected sources (which pre-filters to confirmation bias), then adopt the recurring domain term (_tautological test_, _over-editing_, _seam_) rather than a paraphrase.

## Phrasing and rule budgets

State each rule in one plain sentence carrying its name and firing condition; avoid splitting a rule across a bold heading, definition line, and trigger line.

Use plain sentences over markup (tags, capitals, bold emphasis). Reserve numbered lists strictly for true sequences: numbering independent rules implies execution order and lower priority for later items.

Omit verbatim code or layout templates from exploratory documents, where concrete snippets cause surface anchoring and template propagation.

Count rules, not only words: adherence drops past roughly forty simultaneous instructions. At that point, split the document or move work into a separate pass rather than polishing one dense page.

## Pruning

Keep each meaning in a single source of truth so changes are one-place edits and no meaning inflates past its real rank (the inverse of a leading word, which intentionally repeats a token, never a definition).

Treat the environment as a source of truth: do not cache cheap lookups (`package.json`, config files, directory layout, `--help`). Record only unwritten conventions, rationale, and gotchas the repo does not confess.

Prune for relevance on every edit, cutting exposition, disclosable branches, and stale lines before sediment accumulates.

Hunt no-ops sentence by sentence against the model's default behavior: settle disagreements by running the document, not by debate, and delete failing sentences whole rather than trimming words. Apply the same test to leading words, upgrading ones too weak to beat the default (_be thorough_ -> _relentless_).
