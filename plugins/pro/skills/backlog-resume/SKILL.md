---
name: backlog-resume
description: Resume in-progress Pro backlog work with its branch and planning context, or recommend and start the highest-priority open item. Use when the user invokes $pro:backlog-resume, says backlog.resume, or asks what Pro work to continue next.
---

# Pro Backlog Resume

## Reconcile before selection

Treat backlog reconciliation as a mandatory gate. Complete it before ranking items, switching work branches, restoring parked work, or implementing anything.

1. Read and structurally validate `.plan/backlog.json`. Check `lastSequence`, unique IDs, valid statuses and categories, required fields, fingerprints, timestamps, `sourceBranch`, `planningDocs`, `mvpBatch`, and parked or blocked metadata. Do not discard unknown fields.
2. Detect exact and likely duplicates across every non-terminal item. Exact duplicates with identical intent may be consolidated mechanically while preserving provenance. For likely duplicates or overlapping scopes, show the candidates and ask which intent should survive.
3. Reconcile every `open` and `in-progress` item against current evidence:
   - matching local and remote branches and their merge relationship to the actual default branch;
   - matching pull requests and merge state when GitHub metadata is available;
   - commits, current implementation, tests, and documentation on the default branch;
   - active, parked, and archived planning documents, checkpoints, errors, and recorded acceptance criteria;
   - dependencies or external conditions that could make the item obsolete or unnecessary.
4. Use batched Git and pull-request queries first. Inspect implementation only for plausible completion or obsolescence matches; do not turn reconciliation into speculative reimplementation.

Classify each actionable item as:

- **valid**: evidence shows the work is still necessary;
- **completed**: a merged PR or equivalent default-branch implementation conclusively satisfies the recorded intent and acceptance criteria;
- **stale metadata**: the work remains valid but status, branch, planning, batch, or parking fields no longer reflect reality;
- **duplicate/obsolete**: evidence indicates overlap or lost necessity;
- **uncertain**: evidence is incomplete, conflicting, or confidence is not high enough to mutate or execute.

Automatically set a conclusively completed item to `resolved`, add `resolvedAt`, `resolvedBranch` when known, `resolutionReason`, and a concise `reconciliationEvidence` record. Apply safe mechanical metadata repairs atomically. Never infer completion from title similarity, a missing branch, a checked box alone, or the mere existence of related code.

For duplicate, obsolete, or uncertain items, conduct a focused interview before changing status or starting work. State the evidence, confidence gap, and smallest decision needed. Ask one material question at a time when later questions depend on the answer. Do not resolve, delete, or implement an ambiguous item by default.

After mutations, validate the backlog again and present a reconciliation summary covering items resolved, repaired, confirmed valid, and awaiting decisions. If unresolved reconciliation questions affect the next candidate, stop for answers. Only then rank the reconciled backlog.

## Select or resume work

Prefer active `mvpBatch` items, then normal `in-progress` items. If several independent items are active, ask which to resume. If none are active, rank visible open items by phase, severity, then oldest creation date and offer the top item as the recommendation; use the `$pro:backlog` branch-start workflow after selection. Do not silently start or resume multiple independent items.

For resumed work, locate `sourceBranch`, verify whether it exists locally or remotely, and switch safely without overwriting unrelated changes. If `planningDocs` points to parked work, restore those docs to `.plan/<normalized-branch>/`, remove parking metadata, and update status only after the filesystem and branch operations succeed.

Read all planning notes, recent Git history, working-tree status, and the backlog item. Restore actionable state from `checkpoint.json` when present. Read `errors.json`; on a second strike use a genuinely different approach, and at three or more unresolved strikes stop and ask the user before continuing.

Present a concise resume summary: item, branch, last commit, dirty files, plan path, checkpoint state, and unresolved errors. Then continue from the first incomplete planned task and verify work normally. For MVP batches, show completed/total progress and resume the lowest-ID remaining item.
