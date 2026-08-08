---
name: pr
description: Prepare a completed branch for review and create a comprehensive GitHub pull request, including prerequisite checks, planning-archive cleanup, ADR capture, version-bump handling, commits, push, and PR creation. Use when the user invokes `/pro:pr` or `$pro:pr`, says "Pro PR", or asks to finish a feature branch and open a pull request.
---

# Pro PR

## Preconditions

1. Verify the current directory is a Git repository, identify the current branch and base branch, inspect worktree state, and confirm a remote exists.
2. Verify GitHub CLI authentication using the automatic recovery sequence below. Continue this workflow in the same invocation as soon as any credential passes validation.
3. If authentication remains unavailable after exhausting the recovery sequence, or if repository initialization or a remote is missing, explain the exact blocker. Do not initialize a repository, publish a new GitHub repository, or choose repository visibility without explicit user authorization.
4. Confirm the current branch is not the base branch and contains the intended work.
5. Preserve unrelated changes. Never sweep unrelated files into the PR.

### Recover GitHub CLI authentication automatically

Derive the GitHub hostname from the target remote and pass it explicitly to every authentication and API command. Use `GH_TOKEN` and `GITHUB_TOKEN` candidates for `github.com`; for a GitHub Enterprise Server host, use only its applicable `GH_ENTERPRISE_TOKEN` and `GITHUB_ENTERPRISE_TOKEN` candidates. Treat `gh auth status` as diagnostic output, not sufficient proof that the credential usable by subsequent commands works. Validate each candidate by running both `gh api --hostname <host> user --jq .login` and `gh api --hostname <host> repos/{owner}/{repo} --jq .full_name` from the target repository. Never print credential values.

1. Try the current environment first with `gh auth status --hostname <host>`, followed by the two API validation calls. This deliberately gives a valid environment token precedence over broken stored credentials.
2. If current-environment validation fails and an applicable environment token is set, retry all validation commands with both token aliases for that host removed. For `github.com`, use `env -u GH_TOKEN -u GITHUB_TOKEN`; use the corresponding enterprise aliases for a GitHub Enterprise Server host. This checks the stored GitHub CLI credential independently.
3. If neither candidate works, immediately run `env -u GH_TOKEN -u GITHUB_TOKEN gh auth login --hostname <host> --web` for `github.com`, or the equivalent command with both enterprise token aliases removed for GitHub Enterprise Server. This starts GitHub CLI's device web authentication flow without changing the repository's Git transport. Do not stop merely to instruct the user to run the command or require them to invoke `/pro:pr` again. Relay the one-time code and URL when interaction is required, wait for authentication to finish, then rerun both stored-credential API validations.
4. After device authentication, if stored-credential validation still fails, retry the current environment once more. Continue with whichever validated mode succeeded:
   - Use ordinary `gh` commands when the current environment validated.
   - Prefix every subsequent `gh` command in this workflow with the same host-appropriate token cleanup when only the stored credential validated.
   - Keep Git push authentication separate from GitHub API authentication. Preserve the remote's existing SSH or HTTPS transport and validate it with a read-only remote query before pushing; do not run `gh auth setup-git` or change the Git protocol automatically.
5. Stop only after every applicable candidate and the device-login recovery have failed or user interaction cannot be completed. Report the commands attempted and the final error without exposing secrets.

## Prepare the branch

1. Read repository instructions and inspect commits and the complete diff against the base branch.
2. Run the relevant test, lint, typecheck, and build commands. Resolve in-scope failures; report unrelated or pre-existing failures precisely.
3. For web applications, use available browser automation when rendered behavior needs verification.
4. Move `.plan/<normalized-current-branch>/` to `.plan/.done/<normalized-current-branch>/`. Preserve a `version-bump.json` inside the archived directory.
5. Record deferred issues in `.plan/backlog.json` with `source: "/pro:pr"` and the current `sourceBranch`.

## Capture architectural decisions

1. Read `.plan/adr-index.json`, archived planning documents, commits, and diff.
2. Skip ADR creation when the branch made no architecturally significant decision or existing ADR entries already cover every decision.
3. Otherwise ensure:
   - `doc/decisions/README.md` describes the ADR format and contains an index.
   - `.plan/adr-index.json` contains `{"lastSequence": 0, "entries": []}` when newly created.
4. Assign monotonically increasing, zero-padded numbers. Create `doc/decisions/NNN-kebab-case-title.md` using:

```markdown
# NNN. Title

Date: YYYY-MM-DD

## Status

Accepted

## Context

## Decision

## Consequences

## Alternatives Considered

## Related

- Planning: `.plan/.done/<normalized-branch>/`
```

5. Update `lastSequence`, append a branch entry with ADR filenames, link each ADR from `doc/decisions/README.md`, and add a Related ADRs section to the archived `plan.md`.

## Check the version

1. Read `references/version-policy.md` and apply its relevance-first automatic policy.
2. Locate the primary version source, such as `package.json`, `Cargo.toml`, `pyproject.toml`, plugin metadata, or `VERSION`. Skip when the project has no version.
3. Determine whether the branch changes the versioned software artifact. Content, records, data, prose, and operational updates default to no bump even when a package manifest exists only for repository tooling.
4. When the branch already contains a valid version change, honor it and infer its bump type. When an unchanged version has an unambiguous policy result, apply that result automatically without asking the user.
5. Ask only when version ownership, format, branch intent, or release policy is genuinely ambiguous or conflicting. Do not interrupt merely because an inferred choice could later be corrected.
6. When changing a version, update clearly coupled manifests or lockfiles without creating a Git tag. Preserve or refresh repository-specific build metadata using an existing helper when available.
7. When a version changed, write `.plan/.done/<normalized-branch>/version-bump.json`:

```json
{
  "version": "<new version>",
  "confirmedAt": "<ISO 8601 timestamp>",
  "bumpType": "minor"
}
```

Infer `bumpType` by comparing semantic versions. Do not create `version-bump.json` when the automatic result is no bump. Include the relevance decision, inference, and resulting version in the PR body and final report.

## Commit and create the PR

1. Review `git diff --check`, status, staged diff, and recent commit history.
2. Create focused commits using the repository's conventions. Never add generated-attribution or co-author trailers unless explicitly requested.
3. Push the current branch and set upstream when needed.
4. Build the PR title and body from the actual diff and verification evidence. Include a concise summary, verification commands/results, ADRs or version changes when relevant, and known limitations.
5. Create the PR with `gh pr create`, then return its URL.
6. Re-read the created PR to confirm its base, head, title, body, and state.

If automated creation is blocked, provide exact manual commands tailored to the detected branch and remote without claiming the PR was created.
