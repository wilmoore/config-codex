# Automatically Recover GitHub Authentication in Pro PR

## Requirements

- Detect when the credential selected by GitHub CLI is unusable.
- Try both the current environment credential and the stored GitHub CLI credential without user prompting.
- Start device authentication automatically when neither non-interactive credential works.
- Resume the same `/pro:pr` invocation after recovery and consistently use the validated credential mode.
- Avoid printing tokens or weakening the existing repository and remote preconditions.

## Decisions

- Validate authentication with authenticated API calls for both user identity and target-repository access; treat `gh auth status` as diagnostic only.
- Prefer the current environment so a valid `GITHUB_TOKEN` is not hidden by a broken stored credential.
- Target the remote's explicit GitHub hostname and remove both host-appropriate token aliases only when testing or using a stored credential that has independently passed validation.
- Attempt device login only after both non-interactive candidates fail.
- Preserve the remote's existing Git transport rather than mutating host-wide Git configuration during API authentication recovery.

No existing ADR constrains this behavior, and this change does not introduce a project-level architectural decision.

## Implementation

- [x] Add an explicit authentication recovery sequence to the Pro PR preconditions.
- [x] Define validation and command-mode persistence after recovery.
- [x] Review the resulting skill for internal consistency and unsafe credential handling.

## Verification

- [x] Inspect the complete diff and run `git diff --check`.
- [x] Confirm the workflow covers a valid environment token, a valid stored credential, device-login recovery, post-login fallback, and terminal failure.
- `git diff --check` passed.
- CodeRabbit structured review completed; valid hostname, token-alias, and web-login findings were addressed. Its recommendation to force HTTPS/setup Git credentials was rejected to preserve existing SSH or HTTPS transport, with read-only transport validation added instead.

## Deferred Issues

None.
