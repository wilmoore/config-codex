---
name: targets
description: Compare an Author manuscript's current chapter and word counts with configured book targets in a read-only progress view. Use when the user invokes $author:targets or asks to see writing goals versus actual progress.
---

# Author Targets

Operate read-only and require `book/book.json`. Count `book/chapters/*.md` from disk, excluding intent files. Strip YAML frontmatter and Markdown syntax before word counting, calculate total words and average words per non-empty chapter, and report empty chapters separately.

Read `bookType` and `targets`; preserve custom values. If targets are missing, use:

| Type | Chapters | Words/chapter | Total words |
|---|---:|---:|---:|
| business | 8–12 | 4,000–6,000 | 40,000–60,000 |
| technical | 15–25 | 3,000–5,000 | 60,000–100,000 |
| field-guide | 5–10 | 3,000–5,000 | 20,000–40,000 |
| memoir | 12–20 | 4,000–6,000 | 60,000–80,000 |
| academic | 8–12 | 6,000–10,000 | 80,000–100,000 |
| general | 10–15 | 4,000–6,000 | 50,000–75,000 |

For each metric label the current value as below, in range, or above; being above is informative, not automatically a defect. Show the source of targets and direct edits to `$author:targets-edit`. Do not update cached word counts or any project files.
