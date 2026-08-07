---
name: backlog-resume
description: Resume in-progress Pro backlog work with its branch and planning context, or recommend and start the highest-priority open item. Use when the user invokes $pro:backlog-resume, says backlog.resume, or asks what Pro work to continue next.
---

# Pro Backlog Resume

Read and validate `.plan/backlog.json`. Prefer active `mvpBatch` items, then normal `in-progress` items. If several independent items are active, ask which to resume. If none are active, rank visible open items by phase, severity, then oldest creation date and offer the top item as the recommendation; use the `$pro:backlog` branch-start workflow after selection.

For resumed work, locate `sourceBranch`, verify whether it exists locally or remotely, and switch safely without overwriting unrelated changes. If `planningDocs` points to parked work, restore those docs to `.plan/<normalized-branch>/`, remove parking metadata, and update status only after the filesystem and branch operations succeed.

Read all planning notes, recent Git history, working-tree status, and the backlog item. Restore actionable state from `checkpoint.json` when present. Read `errors.json`; on a second strike use a genuinely different approach, and at three or more unresolved strikes stop and ask the user before continuing.

Present a concise resume summary: item, branch, last commit, dirty files, plan path, checkpoint state, and unresolved errors. Then continue from the first incomplete planned task and verify work normally. For MVP batches, show completed/total progress and resume the lowest-ID remaining item.
