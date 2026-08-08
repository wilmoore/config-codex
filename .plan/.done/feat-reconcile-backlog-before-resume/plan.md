# Reconcile Backlog Before Resuming Work

## Requirements

- Run reconciliation before ranking, selecting, switching branches, or implementing backlog work.
- Validate schema, identifiers, fingerprints, statuses, duplicates, branch references, planning artifacts, batch metadata, and timestamps.
- Compare every actionable item with Git history, branches, merged PRs when available, plans, archived plans, and current implementation evidence.
- Automatically resolve items only when completion evidence is conclusive and record the evidence.
- Repair safe, mechanical metadata drift atomically.
- Ask focused interview questions when completion, necessity, duplication, or intended scope is uncertain.
- Re-rank only the reconciled backlog and never silently begin a materially broad batch.

## Decisions

- Reconciliation is a mandatory gate, not an optional diagnostic mode.
- A matching merged PR or equivalent verified default-branch implementation is strong completion evidence; title similarity alone is not.
- Ambiguity must not be converted into either implementation or resolution. Present evidence and ask the smallest material question.
- Automatic cleanup remains local backlog maintenance unless the encompassing workflow separately authorizes commits or pushes.
- Preserve auditability with reconciliation timestamps, evidence, and resolution reasons.

## Implementation

- [x] Add the reconciliation gate and evidence hierarchy to `backlog-resume`.
- [x] Define safe automatic repairs, conclusive resolution, duplicate handling, and interview behavior.
- [x] Add regression assertions for the new invariants.
- [x] Run repository checks and review the final diff.

## Risks

- False-positive resolution could hide necessary work; require conclusive evidence.
- Remote PR evidence may be unavailable; degrade to local evidence and interview instead of guessing.
- Large backlogs can make reconciliation expensive; use batch Git/PR queries and inspect implementation only for plausible matches.

## Verification

- Plugin lifecycle regression test asserts mandatory reconciliation, evidence checks, automatic resolution, and ambiguity interviews.
- Full `make check` and `git diff --check` pass.
- `python3 -m json.tool .plan/backlog.json` passed.
- CodeRabbit was available but could not authenticate because its local login server failed to start (`port 0`); no review findings were produced.

## Deferred issues

None.

## Pull request preparation

- No ADR was created because the change refines an existing skill workflow without introducing a project-level architectural decision.
- Automatic version policy: shipped plugin behavior on `feat/*` requires a minor bump; `0.2.0` became `0.3.0+codex.20260808203901`.
