# Automatic Version Policy

Apply this policy without asking when its inputs are unambiguous. A version decision is reversible;
routine inference is not a reason to interrupt PR preparation.

## Decide relevance first

Determine whether the diff changes a versioned software artifact, public package, plugin, executable,
service, or library. A repository can contain `package.json`, `pyproject.toml`, or similar files only
to support validation or tooling; their presence alone does not make content changes releasable
software changes.

- Content, opportunity records, datasets, prose, runbooks, planning records, and external-operation
  records default to **no bump**.
- Software behavior, shipped configuration, public interfaces, dependencies, or packaged plugin
  behavior use the branch policy below.
- Report the relevance decision; do not ask for confirmation when it is clear.

## Infer the bump

| Branch intent | Default for relevant software |
| --- | --- |
| `feat/*` | minor |
| `fix/*` | patch |
| `perf/*` | patch |
| `docs/*` | none |
| `chore/*` | none |
| `ops/*` | none |
| `test/*` | none |
| `refactor/*` | none |
| `spike/*` | none |

If the branch already changes a valid SemVer version, honor that explicit change and infer its type.
For an unchanged relevant software version, apply the table automatically. Update clearly coupled
manifests and lockfiles, but leave tagging to the post-merge workflow.

When an existing repository helper manages build metadata or cachebusters, use it after applying any
required core SemVer bump. A build-metadata-only change has `bumpType: "build"`.

## Ask only for real ambiguity

Ask one focused question only when at least one of these conditions applies:

- multiple plausible primary version sources disagree and ownership cannot be derived;
- the version format is malformed or non-SemVer and no repository policy explains it;
- branch name, commits, and diff materially disagree about intent;
- an explicit breaking or release branch has no established repository policy;
- the branch contains an unexplained downgrade or incompatible manual version change.

Do not ask merely because the version was unchanged, the project is pre-1.0, or a recommendation can
be inferred from conventional branch intent.

## Regression examples

| Scenario | Result |
| --- | --- |
| Relevant `feat/*`, `0.1.0` unchanged | apply `0.2.0` automatically |
| Relevant `fix/*`, `1.4.2` unchanged | apply `1.4.3` automatically |
| Relevant `perf/*`, `2.0.0` unchanged | apply `2.0.1` automatically |
| Documentation-only `docs/*` | no bump |
| Opportunity records on `ops/*` with tooling `package.json` | no bump |
| Valid version already changed by branch | honor it and infer bump type |
| Cachebuster-only metadata changed | honor it as build bump |
| Conflicting version sources or intent | ask one focused question |
