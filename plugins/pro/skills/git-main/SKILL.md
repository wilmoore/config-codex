---
name: git-main
description: Safely standardize a Git repository's default branch as main. Use when the user invokes $pro:git-main or explicitly asks to rename a local or remote default branch to main.
---

# Pro Git Main

Treat branch renaming and remote deletion as destructive operations requiring exact inspection and explicit confirmation.

## Inspect

Verify the directory is a Git repository. Determine the current branch, local branches, worktree state, remotes, remote default branch, and whether `main` already exists locally or remotely. For GitHub remotes, validate API access and repository permissions without exposing credentials.

Stop when the worktree is dirty, HEAD is detached, `main` exists as a different branch, the current branch is not the verified default branch, or required remote permissions are absent. Explain the precise condition; do not offer a force bypass.

If local and remote defaults are already `main`, report a no-op and finish.

## Confirm

Before mutation, state the old branch, target branch, remote, and exact effects: local rename, new remote branch, remote-default update, old remote deletion, and tracking update. Require the user to confirm the phrase `CONFIRM RENAME TO MAIN`. Any other answer cancels without changes.

## Rename

For a local-only repository, rename the current branch with non-force Git operations and verify the result.

For a remote GitHub repository:

1. rename the local default branch to `main`;
2. push `main` and set its upstream;
3. update the repository default branch through the GitHub API;
4. verify the remote default now points to `main`;
5. delete the exact old remote branch;
6. verify tracking and remote refs.

Stop at the first failure that could make subsequent steps unsafe. Report completed and incomplete effects plus exact recovery commands. Never force-delete or silently overwrite an existing branch.
