---
name: spec
description: List imported specifications or show one specification with its source content, extracted-item counts, and backlog traceability. Use when the user invokes $pro:spec or asks to inspect imported Pro specifications.
---

# Pro Spec

This workflow is strictly read-only: do not modify specs or backlog, create branches, or start work.

Read `.plan/specs/index.json`. If absent or invalid, explain the issue and suggest `$pro:spec-import`. With no requested ID, list every indexed specification with ID, title, source, import time, epic/story counts, and backlog status counts when available.

With an ID, find its exact index entry, validate that its referenced file remains under `.plan/specs/`, read it, and find related backlog items by `sourceSpec` or fingerprint prefix `spec|<id>|`. Show metadata, extraction counts, related items with status/category/phase, and enough source content to answer the request. If the document is long, summarize its structure and offer relevant sections instead of flooding output.

Clearly distinguish missing files, stale index entries, and zero extracted items. End with traceability guidance to `$pro:backlog` and `$pro:spec-import` when relevant.
