---
name: ops
description: Execute lightweight operational work using a mandatory ops branch, minimal planning, backlog traceability, and external-change recording. Use when the user invokes $pro:ops or requests a structured task that is neither a feature nor routine maintenance.
---

# Pro Ops

Create and switch to `ops/<task-slug>` before investigating project implementation. Preserve unrelated work and stop if this cannot be done safely.

Review relevant ADRs and infer one mode:

- `external-only`: a CRM, dashboard, status, or other external system changes;
- `repo-only`: docs, runbooks, records, or configuration change in the repository;
- `mixed`: both.

State the mode and confidence. Proceed automatically at high confidence, ask one confirmation at medium confidence, and ask the user to choose at low confidence. When confidence is low or the user overrides the inference, save the input, scores, result, and timestamp to `.plan/<branch-slug>/inference.json`.

Define the target and one-sentence success criterion. Add an in-progress `ops` backlog item with medium severity, unique fingerprint, `source: "$pro:ops"`, and the branch. Create a lean `plan.md`; create `outcome.md` for external-only or mixed work.

Execute the smallest sufficient change. External writes must remain within the user's authorized systems and scope. Record actual external outcomes without secrets. Check Git status and verification afterward. If repo changes exist, propose a coherent commit and fast-forward integration; do not merge or push without the authorization implied by the user's request, and stop if fast-forward is impossible. Confirm before branch deletion. Report repository and external outcomes together.
