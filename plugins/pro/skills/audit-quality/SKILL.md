---
name: audit-quality
description: Audit the current branch for requirements coverage, tests, edge cases, error handling, documentation, and production readiness, then report and optionally backlog findings. Use when the user invokes $pro:audit-quality or says audit.quality.
---

# Pro Quality Audit

This is read-only analysis unless the user chooses backlog capture. Establish project architecture, current branch, changed scope, repository instructions, and planning requirements.

Evaluate:

- requirements and acceptance-criteria coverage;
- unit, integration, and end-to-end tests for changed behavior;
- boundary, empty, null, failure, and concurrency cases where relevant;
- error handling and user-facing errors;
- documentation and exported/complex API clarity;
- production readiness: debug statements, TODO/FIXME, secrets, hardcoded environment values, validation, authorization, obvious performance hazards, accessibility, and i18n.

Be evidence-based and conservative. Each finding needs severity, category, file and lines where applicable, description, recommendation, and fingerprint `<file>:<start>-<end>|<issue-type>`. Distinguish confirmed defects from risks and skipped checks.

Display a Markdown report and save it to the system temp directory as `audit-quality-<timestamp>.md`. Include totals by severity and the commands/checks run.

Offer to capture selected findings in `.plan/backlog.json`. Deduplicate by fingerprint; map security to `security`, tests to `tests`, accessibility/i18n to `i18n`, debt/TODO to `debt`, requirement gaps to `feature`, and error handling to `bug`. Use `source: "$pro:audit-quality"` and current branch. Opening the report in a GUI requires explicit user approval.
