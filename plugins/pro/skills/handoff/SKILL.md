---
name: handoff
description: Generate a comprehensive, evidence-based codebase handoff covering architecture, features, health, setup, operations, security posture, Git practices, and tribal knowledge. Use when the user invokes $pro:handoff or requests developer transition documentation.
---

# Pro Handoff

Inspect the repository read-only and use actual evidence. Mark unavailable information as “Not found” or “Not configured”; label inferences. Never expose environment or secret values.

Cover:

1. overview, purpose, version, license, repository, languages, and project type;
2. frontend, backend, data, infrastructure, CI/CD, and external integrations;
3. directory structure, entry points, architecture, data flow, schemas, errors, and observability;
4. working features and planned work from code, docs, issues, and `.plan/`;
5. known bugs, debt, TODO/FIXME/HACK, skipped tests, hotspots, and abandoned-code indicators;
6. dependency, test, lint, type, build, and codebase metrics using safe available commands;
7. prerequisites, environment-variable names, first-run setup, common commands, and gotchas;
8. APIs and documentation inventory;
9. environments, deployment, rollback, monitoring, runbooks, and incident response;
10. authentication, authorization, secrets practices, validation, and documented security concerns;
11. default branch, conventions, recent activity, ownership, and contributors.

Avoid expensive network-dependent or mutating checks unless explicitly requested. State when metrics are unavailable or stale.

Save one Markdown report as `handoff-<project>-<timestamp>.md` in the system temp directory and display an executive summary plus path. End the report with timestamp, current commit, and `Generator: Codex $pro:handoff`. Copying it to the clipboard or opening it requires explicit approval.
