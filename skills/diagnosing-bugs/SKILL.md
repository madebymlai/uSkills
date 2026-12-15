---
name: diagnosing-bugs
description: Diagnosis loop for hard bugs, flakes, and perf regressions. Use when root cause is unclear or asked to debug.
---

# Diagnosing Bugs

Each phase ends on a gate. Advance only when it holds.

## Phase 1: Build a tight feedback loop

This phase is the skill: once a tight signal goes red on the bug, the rest is mechanical. Reading code to theorize before a red command exists? Stop; build the loop first.

Pick the fastest automated signal hitting the bug:

- Standard: failing seam test, HTTP/CLI script, snapshot diff, or browser check (headless script or browser tools) asserting DOM, console, or network.
- Trace replay: save a real request, payload, or event log; replay it in isolation.
- Minimal harness: boot the smallest subsystem invoking the failing path.
- Property/fuzz loop: run hundreds of generated inputs for intermittent wrong output.
- Bisect/differential: automate `git bisect run`, or diff one input across old vs. new versions/configs.
- HITL (last resort): if manual UI steps are unavoidable, copy and fill `scripts/hitl-loop.template.sh`, have the user run it, and read its result file.

Tighten until fast, deterministic (pinned clock, seeded RNG, isolated state), unattended, and sharp (exact symptom, not just non-zero exit). For Heisenbugs/flakes, amplify failure rate first (repeat, parallelize, add contention, constrain resources, narrow timing) until reliable (50% flake is debuggable; 1% is not).

Cannot build a loop? Stop, list attempts, ask the user for access, a captured artifact (HAR, logs, core dump, recording), or temp instrumentation; wait before theorizing.

Gate: one named command, run with output shown, red on the exact symptom, fast, unattended, repeatable.

## Phase 2: Minimize the repro

Log Phase 1's baseline error, output, or timing. Strip unrelated inputs, callers, config, and steps one by one, re-running each time to confirm the exact same symptom fails.

Gate: small, isolated repro with unrelated layers/inputs gone, still red on the baseline symptom.

## Phase 3: Hypothesize

Write 3 to 5 ranked, falsifiable hypotheses before testing any (single-hypothesis debugging anchors on the first guess), each predicting what clears or worsens failure. Drop or sharpen non-predictive guesses.

If interactive, post the ranked list before testing so domain context can re-rank or prune it, then continue without blocking.

## Phase 4: Instrument and bisect

Design probes to split competing hypotheses; change one variable at a time so confounders or observer effects do not mask timing bugs.

Use a debugger or REPL first; else add boundary logs tagged `[DEBUG-<id>]` for one-grep cleanup.

For perf regressions, measure a baseline (timing harness, profiler, query plan) and bisect before editing code.

Gate: before editing prod code, state the confirmed mechanism in two sentences: where wrong state originates (not just where it threw) and why it causes the symptom.

## Phase 5: Fix and lock down

Fix where wrong state originates; swallowing errors, widening guards, adding retries, or loosening checks at the throw site only masks symptoms.

Write a failing regression test first when a real seam exists (caller bug pattern, asserting mechanism, not "does not throw"). If every seam is too shallow for the chain or concurrency, report the missing seam and skip the shallow test.

Watch the test fail on the symptom, apply the fix, watch it pass, and re-run the un-minimized Phase 1 command to confirm the original symptom is gone.

## Phase 6: Cleanup

Before done: grep `[DEBUG-...]` and remove temp logs, delete throwaway harnesses/scripts, confirm Phase 1 loop and regression test stay green (or note the missing seam), and record the confirmed mechanism in the commit/PR message.
