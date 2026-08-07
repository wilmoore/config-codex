---
name: audit
description: Run the complete Pro quality and security audits and produce a unified scorecard, detailed report, and optional deduplicated backlog capture. Use when the user invokes $pro:audit or requests a comprehensive project audit.
---

# Pro Full Audit

Run the complete `$pro:audit-quality` and `$pro:audit-security` procedures over the same repository state. Keep analysis read-only until the user explicitly selects backlog findings.

Deduplicate overlapping findings by fingerprint and evidence, retaining the clearest description and highest justified severity. Produce:

- project profile, branch, scope, and timestamp;
- quality category scores and evidence;
- security scorecard, scanners run, and skipped checks;
- unified critical/high/medium/low totals;
- detailed findings grouped by severity and category;
- release-readiness recommendation with explicit limitations.

Save a timestamped `full-audit-<timestamp>.md` report in the system temp directory and display its executive summary. Never print secret values.

Offer one consolidated backlog-selection step. Preserve fingerprints, map findings to the standard backlog categories, deduplicate against existing items, and use `source: "$pro:audit"`. Do not open the report or install tools without explicit approval.
