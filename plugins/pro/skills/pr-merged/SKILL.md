---
name: pr-merged
description: Complete post-merge repository cleanup after a GitHub pull request merges, including merge verification, missed ADR capture, base-branch synchronization, release tagging from recorded version metadata, backlog resolution, and safe local/remote branch deletion. Use when the user invokes `/pro:pr-merged` or `$pro:pr-merged`, says "Pro PR merged", or asks to finish the development cycle after a PR merged.
---

# Pro PR Merged

## Verify the merge

1. Resolve the PR from the supplied number, URL, or current branch.
2. Use `gh pr view` to verify the PR is actually merged and capture its merge commit, head branch, base branch, and URL.
3. Stop if the PR is open, closed without merge, ambiguous, or cannot be verified. Never perform post-merge deletion based only on conversational assertion when the remote state is available.
4. Inspect the worktree and preserve unrelated changes before switching branches.

## Capture missed ADRs

1. Check `.plan/adr-index.json` for an entry matching the merged head branch.
2. If ADRs already cover the branch, continue.
3. Otherwise review `.plan/.done/<normalized-head-branch>/`, the PR diff, and merged commits for architecturally significant decisions.
4. If decisions exist, follow the repository's ADR convention. If none exists, use zero-padded `NNN-kebab-case-title.md` files with Context, Decision, Consequences, Alternatives Considered, and Related sections.
5. Update `.plan/adr-index.json`, `doc/decisions/README.md`, and the archived `plan.md`.
6. Commit and push ADR-only follow-up changes to the base branch only after verifying the base is current and the changes are limited to those records.

## Synchronize and tag

1. Fetch the remote base branch.
2. Switch to the base branch and pull using the repository's safe default strategy. Do not overwrite local changes.
3. Find `.plan/.done/<normalized-head-branch>/version-bump.json`.
4. If absent, skip tagging.
5. If present:
   - Read the recorded version.
   - Inspect existing tags. Match their `v` prefix convention; default to `v<version>` when no tags exist.
   - Verify the tag does not already exist locally or remotely.
   - Verify the version file on the merged base branch contains the recorded version.
   - Create the tag at the verified merge commit or merged base commit as appropriate, then push that exact tag.
   - If the tag exists, report it and do not recreate or move it.

## Resolve the backlog

1. Open `.plan/backlog.json` when present.
2. Find the unresolved item whose `sourceBranch` exactly matches the merged head branch.
3. Set `status` to `"resolved"` and add `resolvedAt` with the current ISO 8601 timestamp.
4. If no item matches, continue without treating it as an error.
5. Commit and push this update when it was not already part of a required follow-up commit.

## Delete the merged branch safely

1. Confirm the active branch is the base branch.
2. Confirm the local head branch is fully merged.
3. Delete the local head branch with the non-force form.
4. Re-check the remote branch. Delete it only when it still exists and the verified PR used that exact head branch.
5. Never force-delete a branch with unmerged commits. Report what remains instead.

## Report

Return the verified PR URL and merge commit, synchronized base branch, tag result, backlog result, ADR result, and local/remote branch cleanup result. Do not attempt to clear or erase the conversation; simply state that the development cycle is complete.
