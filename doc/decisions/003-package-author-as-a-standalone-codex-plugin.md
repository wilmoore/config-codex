# 003. Package Author as a Standalone Codex Plugin

Date: 2026-10-25

## Status

Accepted

## Context

The legacy Author workflows form a cohesive long-form writing product with their own invocation namespace, lifecycle, bundled compilation assets, and marketplace identity. Folding them into Pro would blur product boundaries and couple writing workflows to software-delivery releases. The repository's lifecycle tooling previously assumed exactly one plugin.

## Decision

Package Author as an independent Codex plugin under `plugins/author`, with one self-contained Codex skill for each of its ten public workflows and skill-local agent metadata. Keep compilation tooling as assets of the initialization skill. Generalize shared lifecycle commands to select a plugin by `PLUGIN_NAME`, validate every repository plugin, and register Author as a separate personal-marketplace entry.

## Consequences

- Author can be installed, versioned, and discovered independently from Pro.
- Writing-specific behavior and authorization boundaries remain isolated from software-delivery workflows.
- Repository lifecycle tooling supports multiple plugins without duplicating scripts.
- Each plugin still requires its own marketplace entry, source link, cachebuster, installation, and new-thread reload.

## Alternatives Considered

- Add all Author workflows to the Pro plugin.
- Publish Author skills individually without a plugin boundary.
- Duplicate the Pro lifecycle scripts specifically for Author.
- Copy the legacy command and plugin-instruction structure without Codex-native adaptation.

## Related

- Planning: `.plan/.done/feat-feature-port-author-plugin/`
- ADR 001: Port legacy workflows as Codex-native skills
