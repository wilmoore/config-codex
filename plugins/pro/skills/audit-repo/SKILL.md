---
name: audit-repo
description: Audit Git history, current files, ignore rules, environment templates, and CI configuration for secret exposure and public-repository readiness. Use when the user invokes $pro:audit-repo, says audit.repo, or asks whether a repository is safe to make public.
---

# Pro Repository Audit

Keep the audit read-only unless the user explicitly selects findings for backlog capture. Never print detected secret values; report only type, redacted evidence, path, line or commit, and remediation. Do not install scanners.

## Inspect exposure

1. Establish repository root, current branch, and commit.
2. Check for `trufflehog` and `gitleaks`. Use an available tool to scan full history without updating itself. If neither exists, mark historical scanning skipped and continue.
3. Scan tracked current files for credential patterns, excluding dependencies, builds, lockfiles, and obvious fake fixtures. Treat matches as candidates until context confirms them.
4. Inspect tracked filenames for `.env`, key/certificate files, credentials, and secret manifests.
5. Evaluate `.gitignore` coverage based on technologies actually present. Do not flag irrelevant missing patterns.
6. Compare environment-variable names in local env files and example templates without revealing values. Flag missing templates, undocumented keys, and actual-looking values in examples.
7. Inspect CI workflows for inline credentials, secret echoing, unsafe interpolation, and failure to use the platform secret store.

Use stable fingerprints: `<file>:<line>|secret-<type>`, `git|<commit>|<file>|secret-<type>`, `tracked|<file>|sensitive-file`, `gitignore|missing-<pattern>`, or `<workflow>:<line>|ci-inline-secret`.

## Report

Rate public readiness:

- any current tracked secret, sensitive tracked file, or inline CI secret: **DO NOT MAKE PUBLIC**;
- only historical exposure or hygiene warnings: **REVIEW REQUIRED**;
- no findings in completed scans: **NO BLOCKERS FOUND**, explicitly noting skipped scans.

Display a redacted summary and save `repository-audit-<project>-<timestamp>.md` in the system temp directory. Include checks run, skipped, and failed; totals by severity; findings; and remediation. A clean static scan is not proof that no secrets exist.

Offer optional deduplicated capture to `.plan/backlog.json` with category `security`, `source: "$pro:audit-repo"`, and the current branch. Opening or copying the report requires user approval.
