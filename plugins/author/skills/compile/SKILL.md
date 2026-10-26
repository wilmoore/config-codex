---
name: compile
description: Compile an initialized Author manuscript into bundled Markdown, SpecMD, LaTeX, or PDF outputs with preflight validation and truthful dependency fallbacks. Use when the user invokes $author:compile or asks to build or preview book artifacts.
---

# Author Compile

Require `book/book.json` and at least one chapter. Read content from disk in numeric order; the manifest chapter list is informational. Include front matter, chapters, and back matter. Warn about empty chapters, missing minimal front matter, broken internal links, or images; block only when output would be invalid.

Accept `specmd`, `latex`, `markdown`, or `all`; ask for a target when omitted. Write generated artifacts only under `book/dist/`:

- SpecMD: `book/dist/specmd/book.md`, with YAML metadata, title and author, generated table of contents, ordered content, and working anchors.
- Markdown bundle: `book/dist/markdown/index.md` plus copied ordered content with previous, next, and index navigation.
- LaTeX/PDF: prefer the project’s `npm run compile:pdf` or bundled `scripts/compile-latex.mjs` when available. Otherwise generate a safe `book.tex`, escaping LaTeX-special characters and converting supported Markdown constructs.

Check dependencies before executing them. Run `pdflatex` twice when available so references settle. If it is unavailable or compilation fails, retain the `.tex` source, report the exact failure, and never claim a PDF exists. Do not install Node, npm packages, or TeX automatically.

Report only artifacts verified on disk, their sizes, chapter and word totals, warnings, and the command needed for any optional fallback. Generated output is derived; never modify source manuscript files during compilation.
