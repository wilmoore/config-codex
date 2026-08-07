---
name: backlog-mvp
description: Execute all open MUST-scope backlog items on one MVP branch with per-item planning, verification, commits, and resumable progress. Use when the user invokes $pro:backlog-mvp, says backlog.mvp, or asks to implement the complete MVP backlog.
---

# Pro Backlog MVP

Explicit invocation authorizes an uninterrupted attempt through the selected MVP scope; do not pause between items for routine confirmation. It does not authorize unsafe, destructive, externally consequential, or ambiguous product decisions. Stop for those conditions or an unrecoverable blocker.

Read and validate `.plan/backlog.json`. Include open items with explicit `phase: "must"`, plus items with no phase and severity `critical` or `high`. Exclude resolved, wont-fix, blocked, already in-progress, and explicit `phase: "wont"` items. If an active `mvpBatch` exists, report its progress and direct the user to `$pro:backlog-resume` instead of starting another batch.

Show explicit and inferred scope, then create `mvp/<project-slug>` (or a date slug) after checking Git state. Create `.plan/mvp-<project-slug>/`. Atomically mark every selected item `in-progress` with `mvpBatch: true`, one shared `mvpBatchStartedAt`, and the branch.

Process items by ID:

1. Create `item-<id>.md` containing requirements, acceptance criteria, approach, risks, and verification.
2. Review relevant repository instructions and ADRs.
3. Implement only that item and run proportionate checks.
4. When verified, set `status: "resolved"`, add `resolvedAt` and `resolvedBranch`, and remove `mvpBatch`.
5. Commit the coherent item changes with a message identifying its backlog ID.
6. Continue automatically.

If interrupted, leave remaining items in-progress with batch metadata so `$pro:backlog-resume` can continue. Never mark an item resolved merely to advance the batch. At completion, report items, commits, checks, branch, and next steps such as `$pro:pr`.
