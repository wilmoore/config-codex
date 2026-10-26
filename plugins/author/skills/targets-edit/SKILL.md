---
name: targets-edit
description: Safely change an Author book's type and chapter, per-chapter, or total word target ranges while preserving all other manifest data. Use when the user invokes $author:targets-edit or asks to change manuscript goals.
---

# Author Targets Edit

Require `book/book.json`, parse it completely, and show current effective targets before asking what to change. Support book type, chapter count, words per chapter, total words, or all targets. Selecting a book type may seed the defaults documented by `$author:targets`; ask before replacing existing custom ranges.

Accept preset or custom integer ranges such as `8-12`, `8 to 12`, or `8 – 12`. Normalize separators, reject negative or nonnumeric values, and ask whether to swap a reversed range rather than silently doing so. Warn when chapter and word ranges imply totals materially inconsistent with the requested total, but allow the user to keep intentional values.

Update only `bookType` and selected fields under `targets`; preserve all unknown keys, formatting semantics, chapter metadata, and publishing state. Write atomically, validate JSON, reread the stored values, and summarize old versus new targets. Do not revise manuscript content to fit a changed target.
