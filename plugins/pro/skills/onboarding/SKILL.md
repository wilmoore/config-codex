---
name: onboarding
description: Guide a developer through verified prerequisites, environment setup, tooling, codebase orientation, and a smoke test. Use when the user invokes $pro:onboarding or asks to onboard a developer to the current repository.
---

# Pro Onboarding

Begin read-only. Detect repository instructions, project type, required runtime versions, package manager from lockfiles, Git requirements, containers/databases, environment templates, build tools, IDE recommendations, hooks, and documented setup commands. Report pass, warning, failure, or skipped for each prerequisite using actual installed versions.

Present a setup plan before mutations. Ask before dependency installation, environment-file creation, containers, migrations, builds, hooks, or long-running servers. Never overwrite an existing env file, reveal values, or substitute real secrets into templates.

When approved:

1. install dependencies with the detected package manager and lockfile-safe command;
2. optionally create a missing env file from the best template and list only variable names needing values;
3. optionally start required containers and run documented migrations;
4. optionally build/typecheck and install existing hooks;
5. orient the developer to README, contributing guidance, architecture/decision docs, top-level structure, entry points, scripts, and support channels;
6. run an appropriate smoke test—web server response, CLI help/version, or library tests—and clean up processes started by this workflow.

Handle failures with exact remediation and continue with independent checks. Save `onboarding-<project>-<timestamp>.md` in the system temp directory with prerequisites, actions, smoke-test evidence, quick-reference commands, and next steps. Use `Generator: Codex $pro:onboarding`. Clipboard copying requires explicit approval.
