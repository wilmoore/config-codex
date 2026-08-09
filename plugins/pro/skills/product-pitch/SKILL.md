---
name: product-pitch
description: Create an evidence-backed ten-slide pitch deck outline from a product brief and validation report. Use when the user invokes $pro:product-pitch or asks to turn validated product research into an investor-ready narrative.
---

# Pro Product Pitch

Resolve the newest brief from `.plan/product/briefs/*.md`, falling back to a legacy non-index `.plan/product/brief.md`, and the newest `.plan/product/validation-*.md`. Accept explicit file paths when supplied. Stop with exact missing prerequisites and recommend `$pro:product-brief` or `$pro:product-validate` as appropriate.

Read the validation verdict. Proceed directly for GO or CAUTION while preserving risks. For NO-GO, summarize the three strongest blockers and ask whether to proceed before writing files.

## Build the narrative

Create ten sections with one main idea each:

1. Hook — durable insight and why now.
2. Problem — specific pain, customer, urgency, and sourced evidence.
3. Solution — value proposition, how it works, differentiator, and demo moment.
4. Market — TAM/SAM/SOM only when supported, trends, and sources.
5. Business model — revenue model, pricing hypotheses, and unknown economics.
6. Traction and validation — demand signals and lessons, never invented traction.
7. Competition — credible alternatives, their strengths, differentiation, and moat.
8. Team — clearly marked placeholders unless user evidence exists.
9. Ask — clearly marked funding, use-of-funds, and milestone placeholders unless supplied.
10. Vision — long-term play, impact, and memorable closing statement.

Include an appendix with source links, key statistics, and the validation score breakdown. Distinguish facts, estimates, and placeholders. Do not fabricate market sizes, team credentials, traction, or citations.

## Save and report

Write `.plan/product/pitch-YYYY-MM-DD-HHMMSS.md` with an ISO generation timestamp, source paths, and validation verdict. Copying to the system clipboard requires explicit approval. Report the output path, generated sections, user-input sections, key validation caveats, and suggested next steps for slide design and rehearsal.
