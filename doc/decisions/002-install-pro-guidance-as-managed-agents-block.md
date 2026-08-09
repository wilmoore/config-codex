# 002. Install Pro Guidance as a Managed AGENTS.md Block

Date: 2026-08-09

## Status

Accepted

## Context

The legacy plugin offered global or project-level symlinks to a bundled instruction file. Codex uses `AGENTS.md` instruction hierarchy, and replacing or symlinking an entire instruction file could erase repository-specific guidance, create surprising global behavior, or make ownership unclear.

## Decision

Ship optional Pro project guidance as a bounded fragment with unique start and end markers. Preview it read-only through `$pro:rules`. Install or update it only in the repository-root `AGENTS.md` through `$pro:rules-install`, after an explicit diff preview and confirmation. Preserve all content outside the managed block, create a timestamped backup before the first mutation, and stop on modified or duplicate managed blocks rather than guessing. Do not install global instructions or symlinks.

## Consequences

- Repository guidance remains locally owned and reviewable in Git.
- Pro can update only its marked content without replacing unrelated instructions.
- Installation is optional and requires user confirmation.
- Existing threads may not observe changes until their instruction context is reloaded.

## Alternatives Considered

- Symlink a bundled instruction file globally.
- Replace the repository's entire `AGENTS.md`.
- Duplicate the guidance independently in every Pro skill.
- Omit reusable project guidance entirely.

## Related

- Planning: `.plan/.done/feat-feature-port-remaining-pro-workflows/`
