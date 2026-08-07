---
name: backlog-add
description: Add a deduplicated, categorized, prioritized item to .plan/backlog.json. Use when the user invokes $pro:backlog-add, says backlog.add, or asks to record work in the Pro backlog.
---

# Pro Backlog Add

Use the user's argument as the full description and derive a concise title of at most 80 characters. Infer category and severity when clear; otherwise ask. Valid categories are `security`, `bug`, `spike`, `ops`, `tests`, `feature`, `chore`, `debt`, and `i18n`; severities are `critical`, `high`, `medium`, and `low`.

Ensure `.plan/backlog.json` exists with `{"lastSequence":0,"items":[]}`. Validate its shape before editing. Search existing open and in-progress items for semantically equivalent work and fingerprints; do not add a duplicate without telling the user.

Increment `lastSequence` exactly once and append:

```json
{
  "id": 1,
  "title": "<title>",
  "description": "<full description>",
  "category": "<category>",
  "severity": "<severity>",
  "fingerprint": "manual|1|<slug>",
  "source": "$pro:backlog-add",
  "sourceBranch": "<current branch or null>",
  "createdAt": "<ISO 8601>",
  "status": "open"
}
```

Use lowercase kebab-case for the slug, collapse repeated hyphens, trim them, and limit it to 50 characters. Preserve unrelated fields and valid JSON. Confirm the new item number and title.
