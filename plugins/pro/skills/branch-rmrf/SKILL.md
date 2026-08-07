---
name: branch-rmrf
description: Permanently destroy a non-default branch and its planning artifacts while recording associated backlog work as aborted. Use only when the user explicitly invokes $pro:branch-rmrf, says branch.rmrf, or clearly requests irreversible branch removal.
---

# Pro Branch RMRF

This workflow is destructive. Never invoke it implicitly.

Refuse on the default branch. Resolve exact targets without mutation: current branch and upstream, unmerged commits, dirty files, active and parked planning directories, matching backlog items, and MVP batch members. Show a destruction preview listing every local file/directory, uncommitted change, local branch, remote branch, and backlog transition.

Require the user to type exactly `RMRF` after the preview. Any other response cancels with no changes. Confirmation does not broaden targets beyond the preview; if targets change, preview and confirm again.

After confirmation:

1. Determine whether the whole MVP batch or only the current item is being aborted.
2. Switch to the actual default branch. Discard dirty work only if it appeared in the confirmed preview.
3. Delete only the resolved planning directories.
4. Mark matching backlog items `aborted`, add `abortedAt` and `resolution: "Aborted via $pro:branch-rmrf"`, and remove parking fields. Preserve the items for history.
5. Delete the exact local branch; delete its exact remote branch only if it exists and was confirmed.
6. Commit and push the backlog update only when explicitly in scope and after checking default-branch divergence.

Report every deletion, whether it is recoverable from Git or a remote, backlog updates, and the final branch. Stop rather than using a broader path, unresolved variable, glob, or recursive workspace-level deletion.
