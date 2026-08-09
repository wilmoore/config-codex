---
name: product-validate
description: Research and rigorously stress-test a product idea, producing a sourced GO, CAUTION, or NO-GO report. Use when the user invokes $pro:product-validate, requests market validation, or wants evidence about demand, competition, timing, buyers, business model, and defensibility.
---

# Pro Product Validate

Accept a supplied brief path, direct idea text, or the newest versioned brief under `.plan/product/briefs/`; fall back to a legacy non-index `.plan/product/brief.md`. If no usable idea exists, stop and recommend `$pro:product-brief`.

## Establish hypotheses

Extract explicit claims about the problem, solution, customer, timing, willingness to pay, and differentiation. Identify evidence that would falsify each claim before researching.

## Research

Search current primary and credible sources for:

- direct evidence of the problem and its severity;
- existing products, substitutes, pricing, reviews, and switching costs;
- target-customer budgets, triggers, and buying resistance;
- market size and growth, with methodology and date;
- technical, policy, behavioral, and distribution timing;
- business-model precedents, unit-economics constraints, and defensibility.

Use multiple independent queries and open the supporting pages. Prefer primary sources, official datasets, company pricing, filings, research papers, and direct customer evidence. Cite every time-sensitive or quantitative claim with a direct link. Separate sourced fact from inference and unknowns. Do not treat search-result snippets, popularity, or competitor funding as proof of demand.

## Judge

Rate demand certainty, market timing, revenue potential, competitive position, and long-term defensibility from 1–10 with evidence. Assign:

- `GO` when evidence supports a clear painful problem, reachable buyer, plausible economics, and credible wedge;
- `CAUTION` when the opportunity is plausible but decisive assumptions remain unverified;
- `NO-GO` when evidence contradicts the core thesis or no viable buyer/wedge is apparent.

Be direct and constructive. State what would change the verdict. Never manufacture certainty from missing evidence.

## Write the report

Create `.plan/product/validation-YYYY-MM-DD-HHMMSS.md` containing the idea, ISO timestamp, verdict, executive summary, market signal, gap analysis, buyer psychology, target customer, timing, business-model reality, competition, risks, core insight, dimension scores, sources, and prioritized next experiments.

Copying to the system clipboard requires explicit approval. Report the verdict, overall score, strongest evidence, top concerns, output path, and whether the next step is `$pro:product-pitch`, targeted validation experiments, or revising the brief.
