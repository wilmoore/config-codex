---
name: chore
description: Complete maintenance work using a mandatory chore branch, ADR review, scoped planning, backlog tracking, implementation, and verification. Use when the user invokes $pro:chore or requests the structured Pro chore workflow.
---

# Pro Chore

Before inspecting implementation details, derive a concise `chore/<kebab-case-task>` branch and create and switch to it. Preserve unrelated work and stop if switching cannot be done safely.

Review related ADRs, repository instructions, affected tooling, and adjacent conventions. Define the task, boundaries, acceptance criteria, risks, and verification. Add an `in-progress` backlog item with category `chore`, severity `medium`, `source: "$pro:chore"`, and the current branch. Create `.plan/<normalized-branch>/plan.md`.

Implement only the agreed maintenance scope. Keep configuration and dependency changes minimal, avoid unrelated cleanup, and update documentation when operational behavior changes. Run checks appropriate to the touched surface, including build or installation checks for dependency/tooling changes. When considering CodeRabbit, read `../../references/coderabbit-review.md` and apply its value gate; most routine chores should skip it.

Finish only when acceptance criteria pass, no new warnings or errors were introduced, deferred issues are recorded, and the planning notes contain the result and verification evidence.
