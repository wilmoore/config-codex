---
name: revise
description: Improve clarity or align tone across selected Author manuscript content while preserving meaning, facts, voice, and unrelated sections. Use when the user invokes $author:revise or asks for a guarded manuscript revision.
---

# Author Revise

Require an initialized book and resolve an explicit scope: section, chapter, chapter range, or full manuscript. Default to a review proposal when scope or revision mode is unclear. Support clarity and tone-alignment modes.

For clarity, shorten tangled sentences, remove avoidable repetition, improve transitions, clarify references, and preserve domain terminology. For tone alignment, infer patterns from representative manuscript passages—sentence rhythm, formality, perspective, contractions, humor, and technical density—then identify deviations. Never homogenize intentionally distinct narrators, quotations, examples, or chapter purposes.

Before writing, show representative proposed changes and explain the effect. Obtain confirmation for a full chapter or multi-file rewrite. Preserve claims, facts, citations, links, Markdown structure, protected phrases, and the author's distinctive voice. Do not invent evidence or silently correct uncertain facts; flag them.

Apply only approved changes, update matching manifest word counts and timestamps, validate JSON, and provide a concise diff summary. If the revision removes more than a small fraction of content or changes the thesis, stop and request explicit approval. Offer an optional repository-local revision note only when the project already tracks such history.
