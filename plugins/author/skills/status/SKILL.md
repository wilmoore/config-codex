---
name: status
description: Inspect an Author book project and report manuscript metrics, inferred milestones, gaps, and the next useful action without changing files. Use when the user invokes $author:status or asks how a book project is progressing.
---

# Author Status

Operate read-only. Require `book/book.json`, then inspect disk content because files—not the manifest chapter list—are authoritative. Count chapter files excluding `*.intent.md`, words after removing frontmatter and Markdown syntax, non-placeholder chapters, intent coverage, front/back matter, publishing artifacts, and verified compilation outputs. Ignore placeholder markers inside code spans, fenced code, and HTML comments.

Infer, never declare, these milestones:

- `thesis-locked`: a stable thesis is present in manifest or core front matter.
- `frame-locked`: title, audience, positioning, and tone are sufficiently defined.
- `outline-locked`: chapter structure exists and is substantially populated.
- `intent-covered`: at least 80% of chapters have intent briefs.
- `how-to-read-locked`: qualifying preface/introduction content exceeds 500 words.
- `sample-chapters-exist`: two or three chapters reach target depth.
- `pitch-ready`: positioning, outline, and representative samples support outreach.
- `manuscript-complete`: every planned chapter contains substantive content.
- `production-ready`: manuscript is complete and required outputs are verified.

Use configured target ranges or the defaults shared by `$author:targets`. Label each inference with its disk evidence and distinguish complete, in progress, and not started. Do not treat a file's existence as proof of valid compilation or publication readiness.

Return title, chapter counts, word totals and average, intent coverage, target comparison, milestone table, warnings, and the single next milestone with concrete actions. Do not create reports or update the manifest.
