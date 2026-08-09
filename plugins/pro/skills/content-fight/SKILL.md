---
name: content-fight
description: Subject content to an adversarial critique-and-rewrite loop until it meets an explicit quality threshold or reaches a bounded stop condition. Use when the user invokes $pro:content-fight or asks for rigorous iterative improvement of copy, prose, scripts, pitches, or documentation.
---

# Pro Content Fight

Resolve the content, intended audience, medium, purpose, constraints, factual sources, protected phrases, and desired voice. Preserve the author's meaning and never invent facts, testimonials, citations, metrics, or credentials.

Score the draft from 0–10 on clarity, specificity, structure, audience fit, credibility, voice, economy, and call-to-action where relevant. Apply medium-specific constraints. A score of 5 is adequate but forgettable; reserve 9–10 for content with no material weakness.

## Iterate

Run a bounded loop of at most five rounds:

1. Critic: identify the three highest-impact weaknesses with quoted locations and actionable fixes.
2. Rewriter: revise the entire piece to address those issues while preserving correct strengths and constraints.
3. Verifier: check factual fidelity, omissions, tone drift, repetition, and whether the score genuinely improved.

Use independent subagents for critic and rewriter roles when supported and proportionate; otherwise separate the roles explicitly in one reasoning loop. Do not leak the target score into a supposedly independent evaluation. Stop early at an agreed threshold, when improvement is negligible for two rounds, when factual support is missing, or when tradeoffs require the user's choice.

Show the initial score, each round's score and material changes, unresolved tradeoffs, final content, and final score. Do not claim `10/10` merely because the iteration limit was reached. Keep earlier drafts unless the user explicitly asks to replace a file, and show a diff before overwriting user content.
