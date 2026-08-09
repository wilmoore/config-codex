---
name: copy-questions
description: Collect the recent unanswered or explicitly selected questions from the current conversation and format them as clean Markdown. Use when the user invokes $pro:copy-questions or asks to extract questions for answering elsewhere or copying to the clipboard.
---

# Pro Copy Questions

Use only conversation content visible in the current thread unless the user supplies another source. Identify direct questions, requested decisions, and unresolved clarification prompts. Exclude rhetorical questions, examples, already-answered questions, superseded prompts, and questions generated only by the user unless they ask to include them.

Preserve meaning while removing conversational filler. Keep dependency order and necessary context in a short indented note; do not add new questions or inferred requirements. Deduplicate semantically identical questions and preserve distinct alternatives.

Present a numbered Markdown preview first. If there are no qualifying questions, say so and do not write or copy anything. Ask for explicit approval before accessing the system clipboard. On approval, use the platform's configured clipboard mechanism and verify success without printing clipboard contents from unrelated applications.

Report the number of questions and whether they were previewed or copied. This skill does not browse conversation history unavailable to the current thread, scrape messaging services, or persist questions to a file unless separately requested.
