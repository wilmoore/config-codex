---
name: backlog
description: Select prioritized work from .plan/backlog.json, create an appropriate branch, mark selected items in progress, and begin structured planning. Use when the user invokes $pro:backlog or asks to start work from the Pro backlog.
---

# Pro Backlog

Read and validate `.plan/backlog.json`. If absent, explain that `$pro:backlog-add` or an audit can populate it. First identify `in-progress` items and offer to resume, block with a reason, or deliberately start additional work.

Show only `open` items, excluding `phase: "wont"` by default and always excluding `status: "wont-fix"`. Group in this order: security, bug, spike, ops, tests, feature, chore, debt, i18n. Sort by phase (`must`, `should`, `could`, `wont`, unset), severity (`critical`, `high`, `medium`, `low`), then age. Infer phase for display when absent: critical/high → must, medium → should, low → could; mark inferred phases.

Let the user select one or more related items. Recommend must items, but do not silently choose a materially broad batch.

Create one branch:

- security, bug, tests → `fix/`
- spike → `spike/`
- ops → `ops/`
- feature → `feat/`
- chore, i18n → `chore/`
- debt → `refactor/`

For one item use `<prefix><category>-<short-title>`; for same-category multiple items use `<prefix><category>-multiple`; for mixed items use `fix/backlog-items-<date>`. Keep names concise and safe. Check Git state and preserve unrelated changes before switching.

After the branch exists, atomically update selected items to `in-progress`, set `sourceBranch` and `startedAt`, and create `.plan/<normalized-branch>/plan.md` with requirements, dependencies, steps, risks, and verification. Then begin planning and implementation under normal Codex authorization rules.
