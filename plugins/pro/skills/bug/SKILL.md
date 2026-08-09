---
name: bug
description: Diagnose and fix a reproducible defect using a mandatory fix branch, root-cause evidence, backlog tracking, implementation, and verification. Use when the user invokes $pro:bug or asks for the structured Pro bug-fix workflow.
---

# Pro Bug

## Start with the branch

Before reading project code or investigating the defect, inspect only enough Git state to confirm the repository, derive `fix/<kebab-case-defect>`, and create and switch to it. If local changes make switching unsafe, preserve them and ask how to proceed. Stop if branch creation fails.

## Establish the defect

Capture the reproduction steps, expected and actual behavior, environment, frequency, and severity. Ask only for missing facts that materially affect diagnosis. Review related ADRs in `doc/decisions/` and `.plan/adr-index.json`, then inspect relevant code, tests, logs, and recent history.

Initialize `.plan/backlog.json` if needed, increment `lastSequence`, and append an `in-progress` bug item with a unique fingerprint, `source: "$pro:bug"`, the current branch, and an ISO timestamp. Create `.plan/<normalized-branch>/plan.md` recording reproduction, hypotheses, evidence, root cause, planned fix, regression tests, and verification.

## Diagnose and fix

1. Reproduce the original failure when possible.
2. Gather evidence before editing. Prefer existing stdout/stderr and application logs; do not add persistent file logging merely to debug.
3. Trace the failure to a root cause and distinguish it from symptoms.
4. Implement the smallest durable fix consistent with repository conventions and ADRs.
5. Add a regression test that fails for the original defect and passes with the fix.
6. Re-run the original reproduction and relevant checks. For web apps, use available browser automation for rendered state, console errors, and network behavior.
7. When considering CodeRabbit, read `../../references/coderabbit-review.md` and apply its value gate. Verify any findings and address only relevant issues.

Record deferred work in the backlog and update `plan.md` with the root cause and verification evidence. Do not claim the bug is fixed without verifying the original failure mode.
