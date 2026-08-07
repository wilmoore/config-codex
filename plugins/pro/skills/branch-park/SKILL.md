---
name: branch-park
description: Safely pause a work branch, preserve its planning context, return associated backlog items to open, and optionally remove the branch for later restoration. Use when the user invokes $pro:branch-park, says branch.park, or asks to park current work.
---

# Pro Branch Park

Refuse on the default branch. Identify the current branch, its upstream, associated backlog items, active or parked planning directory, MVP membership, commits, and working-tree changes.

If the tree is dirty, ask whether to create a WIP commit or stash the changes. Discarding changes is allowed only after an exact `DISCARD` confirmation and a precise preview. For an MVP batch, ask whether to park the whole batch or only the current item.

Move `.plan/<branch-slug>/` to `.plan/.parked/<branch-slug>/` without overwriting an existing parked directory. For each selected matching backlog item, preserve `sourceBranch`, set `status: "open"`, `parkedAt`, and `planningDocs`. Record enough context to resume, including a stash identifier when applicable.

Switch safely to the repository's actual default branch. Commit the planning/backlog state there only when repository state and history make that safe. Before deleting any local or remote branch, show the exact targets and obtain confirmation. Do not force-delete an unmerged branch unless the user explicitly confirms that loss after seeing its unmerged commits. Do not push unrelated changes.

Report what was preserved, backlog IDs, stash or WIP commit, branches removed or retained, and how to resume with `$pro:backlog-resume`.
