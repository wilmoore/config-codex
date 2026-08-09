---
name: spike
description: Run a time-boxed technical investigation on a mandatory spike branch, documenting uncertainty, evidence, findings, and a discard, promote, or merge recommendation. Use when the user invokes $pro:spike or asks for the structured Pro research workflow.
---

# Pro Spike

Create and switch to `spike/<kebab-case-question>` before inspecting project implementation. Preserve unrelated work and stop if this cannot be done safely.

Define the uncertainty to reduce, timebox, success criteria, options, and evidence needed. Review related ADRs. Add an `in-progress` backlog item with category `spike`, severity `medium`, `source: "$pro:spike"`, and create `.plan/<normalized-branch>/plan.md`.

Explore with the smallest useful prototype or experiment. Clearly label throwaway code, avoid production polish, and keep irreversible changes out of the spike. Capture commands, measurements, constraints, failed approaches, and discoveries in `plan.md` or `findings.md`.

Conclude with one recommendation:

- discard: evidence is sufficient and prototype code should not ship;
- promote: open follow-up implementation work with explicit requirements;
- merge: only when the artifact is intentionally production-ready and verified.

State remaining uncertainty and update backlog items accordingly. When considering CodeRabbit, read `../../references/coderabbit-review.md` and apply its value gate. Skip it for disposable experiments; consider one review only when merge is recommended and the executable diff warrants the cost.
