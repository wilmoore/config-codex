---
name: quality-gate
description: Configure CI and local pre-commit checks that mirror detected project build, lint, typecheck, and test commands. Use when the user invokes $pro:quality-gate or asks to establish repository quality gates.
---

# Pro Quality Gate

Inspect repository instructions, package manifests, lockfiles, existing CI, hooks, workspace layout, and actual scripts. Detect TypeScript/Node, Python, Go, Rust, or a mixed/monorepo layout. Present the detected project type, available commands, missing checks, and existing configuration before writing.

Ask how to handle existing CI or hooks: preserve, merge, or replace. Replacement requires explicit approval. Ask which checks to enforce; recommend the checks that already work locally. Never invent a test command or install dependencies without approval.

Create or update the platform-native CI workflow using pinned, current major actions already consistent with the repo. CI is authoritative. Configure local hooks to run a fast staged-file subset where the project already uses a hook system; add Husky/lint-staged or another ecosystem tool only after approval. For monorepos, respect the root package manager and workspace commands.

Before installation or writes, show the planned files, commands, and dependency changes. Preserve unrelated workflow jobs and security permissions. Avoid unsafe interpolation of branch, issue, or PR-controlled values in shell steps.

Run the configured commands locally when feasible, validate workflow syntax, and verify hook executability/configuration. Report files changed, exact checks, skipped gates, dependency changes, verification, and how CI differs from the local hook. Do not claim protection is active until the workflow is committed and the hosting platform has run it.
