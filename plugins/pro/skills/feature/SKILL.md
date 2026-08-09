---
name: feature
description: Plan and implement a new feature from an initial description, including mandatory feature-branch creation, ADR review, scoped planning, backlog tracking, implementation, and verification. Use when the user invokes `/pro:feature` or `$pro:feature`, says "Pro Feature", or asks to begin a structured feature-development workflow.
---

# Pro Feature

## Start safely

Treat creation of a dedicated branch as the first invariant. Before reading project code, investigating the solution, or changing files:

1. Inspect only enough Git state to verify the repository and current branch.
2. Derive a concise `feat/<kebab-case-description>` branch name.
3. Create and switch to that branch.
4. Stop and report the blocker if branch creation fails.

Do not discard or overwrite unrelated user changes. If existing changes make switching unsafe, preserve them and ask the user how to proceed.

## Plan

1. Announce that planning is beginning.
2. Search `doc/decisions/` and `.plan/adr-index.json` for related ADRs. Summarize relevant constraints before proposing changes. Explicitly acknowledge any proposal that revisits an accepted decision.
3. Inspect repository instructions, architecture, tests, and adjacent implementations.
4. Confirm requirements, non-goals, acceptance criteria, risks, and verification strategy. Ask only questions whose answers materially change the implementation; otherwise state reasonable assumptions.
5. Create `.plan/backlog.json` when absent:

```json
{"lastSequence": 0, "items": []}
```

6. Increment `lastSequence` and append an in-progress item:

```json
{
  "id": 1,
  "title": "<brief title>",
  "description": "<full description>",
  "category": "feature",
  "severity": "medium",
  "fingerprint": "feature|1|<slugified-title>",
  "source": "/pro:feature",
  "sourceBranch": "feat/<branch>",
  "createdAt": "<ISO 8601 timestamp>",
  "status": "in-progress"
}
```

Preserve existing fields and formatting where practical. Never reuse a sequence number.

7. Store planning artifacts under `.plan/<normalized-branch>/`, replacing `/` with `-` (for example, `feat/add-dark-mode` becomes `.plan/feat-add-dark-mode/`). Maintain a concise `plan.md` containing requirements, decisions, implementation steps, verification, and deferred issues.

## Implement

1. Implement the agreed scope in small, reviewable changes.
2. Follow repository instructions and existing conventions.
3. Test in proportion to risk. For web UI work, prefer available browser automation for rendered state, console errors, and network behavior.
4. When debugging, inspect existing application logs before asking the user to reproduce. Prefer stdout/stderr over adding persistent application-level file logging.
5. When considering CodeRabbit, read `../../references/coderabbit-review.md` and apply its value gate. Treat any output as review input, verify findings, and address only relevant issues.
6. Add genuinely deferred work to the project backlog with `source: "/pro:feature"` and the current `sourceBranch`.
7. Update `plan.md` with the delivered result and verification evidence.

## Finish

Require all agreed acceptance criteria to be met, relevant checks to pass without new errors or warnings, and any limitations to be clearly documented. Do not claim user verification unless the user actually verified the result.
