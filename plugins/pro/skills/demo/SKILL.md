---
name: demo
description: Interactively demonstrate what a repository does through lightweight, non-destructive exploration. Use when the user invokes $pro:demo, asks for a project walkthrough, or wants to see runnable features without a full onboarding or codebase audit.
---

# Pro Demo

Keep the walkthrough action-first, concise, and reversible. Do not create reports or modify project files.

## Discover

Read repository guidance first. Identify the project from manifests and the README, then classify it as a web app, API, CLI, library, plugin, monorepo, or another detected ecosystem. Discover runnable commands, entry points, public APIs, documentation, tests, and build outputs without installing dependencies or starting processes.

Present a short project summary and a menu containing only actions supported by evidence. Typical actions include starting an existing development command, displaying CLI help, listing plugin skills, showing exports, running tests, reading documentation, or viewing a concise directory tree.

## Demonstrate

Ask before commands that start processes, run tests, build artifacts, open applications, or may take meaningful time. Never install dependencies, alter configuration, seed data, run migrations, or invoke destructive examples as part of a demo.

When starting a process:

1. use the repository's documented command;
2. capture its process or session identifier and readiness output;
3. report the detected local URL or entry point;
4. keep tracking anything started until the demo ends.

Return to the available actions after each demonstration. Gracefully degrade when dependencies or credentials are missing and offer another safe action.

For Codex plugins, enumerate `skills/*/SKILL.md`, summarize frontmatter descriptions, inspect `.codex-plugin/plugin.json`, and report MCP or app companions only when their files exist.

## Finish

Before exiting, list every process started during the walkthrough and ask whether to stop or keep each one. Stop selected processes gracefully and verify termination. Summarize what was demonstrated, what could not run, and the most relevant next workflow such as `$pro:onboarding`, `$pro:wtf`, or `$pro:handoff`.
