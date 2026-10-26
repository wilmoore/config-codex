---
name: init
description: Initialize or upgrade a Markdown-native long-form book project, including its manifest, chapter structure, targets, starter content, compilation scripts, package metadata, and ignore rules. Use when the user invokes $author:init or asks to start an Author book project.
---

# Author Init

Treat Markdown files as the source of truth and repository files as the only persistent state. Work in `book/` and preserve unrelated files.

If `book/book.json` exists, inspect the project before writing. If `scripts/compile-latex.mjs`, `scripts/preview-pdf.mjs`, or the root `package.json` integration is missing, offer a tooling-only upgrade; otherwise report that initialization is complete. Never overwrite an existing book or package manifest without approval.

For a new project, establish whether the user is starting fresh or importing existing material. Route imports to `$author:weave`. Gather title, author, description, and book type. Use these default target ranges:

| Type | Chapters | Words/chapter | Total words |
|---|---:|---:|---:|
| business | 8–12 | 4,000–6,000 | 40,000–60,000 |
| technical | 15–25 | 3,000–5,000 | 60,000–100,000 |
| field-guide | 5–10 | 3,000–5,000 | 20,000–40,000 |
| memoir | 12–20 | 4,000–6,000 | 60,000–80,000 |
| academic | 8–12 | 6,000–10,000 | 80,000–100,000 |
| general | 10–15 | 4,000–6,000 | 50,000–75,000 |

Create `book/chapters`, `book/front-matter`, `book/back-matter`, `book/assets/images`, `book/publish`, and `book/dist`. Write valid `book/book.json` containing title, author, description, book type, targets, an empty chapters array, and an ISO timestamp. Create a title page and preface without inventing substantive prose.

Copy the three files in `assets/` to the project: the two `.mjs` files go in `scripts/`; render `package.template.json` into `package.json` only when no conflicting package manifest exists. If a root package already exists, add equivalent scripts only after inspecting its conventions and preserving every unknown field. Replace template placeholders with a safe package slug, title, and author.

Append only missing ignore entries for `book/dist/`, LaTeX intermediates, `node_modules/`, and common OS files. Validate JSON, confirm every created path, and report optional Node.js 18+ and `pdflatex` dependencies. Do not install packages or open generated files without approval.
