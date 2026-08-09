---
name: rules
description: Preview Pro's optional Codex project-guidance fragment and report whether it is installed in AGENTS.md. Use when the user invokes $pro:rules or asks to inspect the Pro plugin's recommended repository guidance without changing files.
---

# Pro Rules

Remain read-only. Resolve the active skill directory and locate the bundled fragment at `../../assets/project-guidance.md`; verify the resolved path exists inside the same Pro plugin installation.

Read and display the fragment, its absolute source path, and its purpose. Inspect applicable `AGENTS.md` files from the current directory toward the repository root and report whether an exact `pro-guidance:start`/`pro-guidance:end` managed block is present, absent, duplicated, or locally modified.

Explain that repository and higher-priority instructions continue to govern behavior and that the fragment is optional. Recommend `$pro:rules-install` for a safe preview-and-merge workflow. Do not provide force-overwrite or global symlink commands and do not modify instruction files.
