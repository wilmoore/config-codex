---
name: intent
description: Compress raw notes, transcripts, or ideas into a structured chapter intent brief without drafting prose or filling evidence gaps. Use when the user invokes $author:intent or needs pre-writing structure for one chapter.
---

# Author Intent

Require an initialized book. Collect raw input from user-provided text or an authorized readable file. Work on exactly one chapter per invocation: match an existing chapter by number, slug, title, or themes, or use `00-{slug}.intent.md` for an explicitly new, floating intent.

This is a thinking compressor, not a prose generator. Preserve the author's language where useful, use bullets and structured fields, never imitate voice or write chapter copy, and mark missing material as `[NEEDS INPUT] <specific question>` rather than inventing it.

Create or refine these sections:

1. Core Thesis
2. Why This Chapter Exists
3. Key Arguments / Moves
4. Evidence / Inputs Needed
5. Emotional Arc
6. Reader Takeaway
7. Exclusions / Guardrails
8. Confidence Rating
9. Open Questions

Rate confidence from input completeness: High requires a clear thesis, arguments, and supporting evidence; Medium has a thesis and partial support; Low lacks a stable thesis or material. Present the brief before writing and allow focused refinement. If an intent file already exists, offer to review, refine, or replace it; replacement requires confirmation.

Store the approved brief beside its chapter as `{NN}-{slug}.intent.md`, with YAML fields for chapter, created/updated timestamps, confidence, and status. Preserve unknown frontmatter on revision. Report the saved path and unresolved input needs.
