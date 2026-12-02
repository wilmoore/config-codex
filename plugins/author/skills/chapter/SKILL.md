---
name: chapter
description: Create, inspect, append to, or revise Markdown chapters in an initialized Author book while preserving unrelated content and synchronizing book.json metadata. Use when the user invokes $author:chapter or asks to add or edit a book chapter.
---

# Author Chapter

Require `book/book.json`; otherwise direct the user to `$author:init`. Resolve a supplied number or slug against `book/chapters/*.md`; treat an explicit new title as creation intent, and ask one focused question when the mode is ambiguous.

For creation, inspect both disk files and manifest entries, choose the next unused two-digit number, slugify the title to lowercase hyphen-case, and avoid collisions. Create `{NN}-{slug}.md` with only an H1 and a neutral writing placeholder. Add a manifest entry with numeric chapter number, title, filename, word count, and ISO modification time while preserving unknown fields.

For editing, read the complete file first. Support view, append, section revision, and whole-chapter rewrite. Append without altering existing text. For section revision, identify H2/H3 boundaries and modify only the selected span. Treat whole-chapter replacement as destructive and obtain explicit confirmation after showing its scope. Preserve the author's facts, argument, voice, protected phrases, Markdown structure, and unrelated sections; never invent quotations, evidence, or citations.

After a write, recount words consistently, update only the matching manifest record, validate JSON, and summarize changed sections and counts. If a chapter is missing, suggest close matches. Allow empty placeholders, but label them clearly.
