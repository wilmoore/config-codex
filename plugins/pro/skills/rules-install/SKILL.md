---
name: rules-install
description: Safely install or update Pro's optional Codex guidance as a managed block in a repository AGENTS.md. Use when the user invokes $pro:rules-install or explicitly asks to merge Pro guidance into project instructions.
---

# Pro Rules Install

Install only at repository scope; do not modify global Codex configuration. Verify the Git root, worktree state, applicable instruction hierarchy, and bundled `../../assets/project-guidance.md` source. Stop if the source resolves outside the same Pro plugin installation.

Inspect the root `AGENTS.md` without changing it. Classify the target as absent, containing no managed block, containing one exact block, containing a modified block, or containing duplicates. Preserve every byte outside `<!-- pro-guidance:start -->` and `<!-- pro-guidance:end -->`.

Show a concise diff preview and ask for explicit confirmation before writing. If `AGENTS.md` exists, create a timestamped sibling backup before the first mutation. If an exact current block already exists, report a no-op. Replace a single stale managed block in place; for modified or duplicate blocks, stop and ask how to reconcile rather than guessing. When creating a new file, include only the managed fragment.

After writing, verify marker uniqueness, exact fragment content, Markdown readability, Git diff, and preservation of prior instructions. Report source, target, backup path, and resulting status. Never use a symlink, overwrite unrelated instructions, or claim the guidance affects already-running Codex threads.
