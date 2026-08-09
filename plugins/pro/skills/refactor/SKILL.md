---
name: refactor
description: Improve code structure without intentional behavior changes using a mandatory refactor branch, planning, behavior-preserving tests, and review. Use when the user invokes $pro:refactor or requests the structured Pro refactoring workflow.
---

# Pro Refactor

Create and switch to `refactor/<kebab-case-scope>` before reading project code. Preserve unrelated changes and stop if branch creation is unsafe.

Review relevant ADRs, repository conventions, tests, and call sites. State the structural problem, intended improvement, explicit behavior-preservation boundary, risks, and verification plan. Add an `in-progress` backlog item with category `debt`, severity `medium`, `source: "$pro:refactor"`, and create `.plan/<normalized-branch>/plan.md`.

Establish current behavior with tests before substantial edits. Refactor in small steps, looking for duplication, magic values, hardcoded user-facing strings, unclear types, weak error handling, and unnecessary coupling. Do not silently change public APIs, persistence formats, output, or user-visible behavior. If a behavior change becomes necessary, stop and surface it as a separate decision.

Run the relevant test, type, lint, and build checks; compare behavior at affected boundaries. When considering CodeRabbit, read `../../references/coderabbit-review.md` and apply its value gate, reserving it for substantial cross-boundary refactors. Record deferred issues and verification evidence in the plan.
