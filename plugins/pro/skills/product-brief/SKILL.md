---
name: product-brief
description: Transform unstructured ideas, notes, or voice transcripts into versioned product briefs. Use when the user invokes $pro:product-brief, wants to capture a product idea, or needs a structured foundation for market validation.
---

# Pro Product Brief

Accept direct text, a supplied file, or an interactive idea description. This workflow works without a Git repository.

## Distill the idea

Extract the problem, proposed solution, target customer, timing, business-model hypothesis, assumptions, and unknowns. Ask only focused questions that materially clarify the customer, current alternatives, or willingness to pay. Do not require implementation details, exact pricing, team composition, or funding plans.

Use an encouraging, precise tone; capture the idea without judging its viability.

## Write the brief

Create `.plan/product/briefs/YYYY-MM-DD-<working-title-slug>.md` containing:

- working title and ISO timestamp;
- problem statement, affected customer, pain severity, and current workaround;
- proposed solution, core value, key capabilities, and differentiation;
- primary and optional secondary customers with purchase triggers;
- why-now evidence or hypotheses;
- business model and payer-versus-user distinction;
- numbered key assumptions;
- unchecked open questions.

Use lowercase hyphenated filenames. Avoid overwriting a brief with the same date and slug; add a short distinguishing suffix when needed.

Maintain `.plan/product/brief.md` as a newest-first index with Date, Title, and relative Path columns. If that file exists but is a legacy single brief rather than an index headed `# Product Briefs`, move its content into the versioned directory using its recorded title/date, then create the index. Preserve all legacy content.

## Report

Summarize the problem and solution in two or three sentences, link the created brief and index, mention any migration, and recommend `$pro:product-validate` as the next step. Do not claim validation has occurred.
