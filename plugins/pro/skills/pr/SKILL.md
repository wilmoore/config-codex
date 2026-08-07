---
name: pr
description: Prepare a completed branch for review and create a comprehensive GitHub pull request, including prerequisite checks, planning-archive cleanup, ADR capture, version-bump handling, commits, push, and PR creation. Use when the user invokes `/pro:pr` or `$pro:pr`, says "Pro PR", or asks to finish a feature branch and open a pull request.
---

# Pro PR

## Preconditions

1. Verify the current directory is a Git repository, identify the current branch and base branch, inspect worktree state, and confirm a remote exists.
2. Verify GitHub CLI authentication with `gh auth status`.
3. If authentication, repository initialization, or a remote is missing, explain the exact blocker. Do not initialize a repository, publish a new GitHub repository, or choose repository visibility without explicit user authorization.
4. Confirm the current branch is not the base branch and contains the intended work.
5. Preserve unrelated changes. Never sweep unrelated files into the PR.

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

1. Locate the primary version source, such as `package.json`, `Cargo.toml`, `pyproject.toml`, plugin metadata, or `VERSION`. Skip when the project has no version.
2. Compare the branch version with the base branch.
3. If unchanged, tell the user. Recommend a minor bump for `feat/*`, patch for `fix/*`, and usually no bump for `docs/*`; obtain the user's choice before changing product versioning.
4. When a version changed, write `.plan/.done/<normalized-branch>/version-bump.json`:

```json
{
  "version": "<new version>",
  "confirmedAt": "<ISO 8601 timestamp>",
  "bumpType": "minor"
}
```

Infer `bumpType` by comparing semantic versions; ask when it is ambiguous.

## Commit and create the PR

1. Review `git diff --check`, status, staged diff, and recent commit history.
2. Create focused commits using the repository's conventions. Never add generated-attribution or co-author trailers unless explicitly requested.
3. Push the current branch and set upstream when needed.
4. Build the PR title and body from the actual diff and verification evidence. Include a concise summary, verification commands/results, ADRs or version changes when relevant, and known limitations.
5. Create the PR with `gh pr create`, then return its URL.
6. Re-read the created PR to confirm its base, head, title, body, and state.

If automated creation is blocked, provide exact manual commands tailored to the detected branch and remote without claiming the PR was created.
