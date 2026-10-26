# Port Author Plugin to Codex

## Requirements

- Create a standalone `author` Codex plugin with a valid manifest and personal-marketplace registration.
- Port the ten long-form workflows: chapter, compile, init, intent, publish, revise, status, targets-edit, targets, and weave.
- Preserve the source workflow intent while replacing Claude-specific commands, tool names, runtime guidance, and MCP assumptions with Codex-native behavior.
- Adapt the source plugin-wide guidance into self-contained skill instructions and reusable references or assets where that avoids duplication.
- Include bundled compilation tooling needed by initialized book projects.
- Extend lifecycle tests and documentation so both repository plugins can be validated and installed reliably.

## Dependencies

- Source behavior from the local `ccplugins/author` plugin and its recorded design decisions.
- Codex plugin and skill schemas supplied by the built-in plugin-creator and skill-creator tooling.
- Existing personal marketplace at `~/.agents/plugins/marketplace.json`; repository changes must not overwrite unrelated entries.

## Steps

1. Inventory complete source commands, shared guidance, bundled scripts, and Author-specific decisions.
2. Scaffold the repository-local Author plugin and register it in lifecycle configuration.
3. Translate shared authoring conventions and all ten commands into Codex-native skills with agent metadata.
4. Port compilation assets and remove Claude-specific tool and invocation assumptions.
5. Expand lifecycle tests, Makefile targets, and documentation for multi-plugin operation.
6. Validate manifests, skills, marketplace expectations, scripts, and the complete repository diff.

## Risks

- Long source commands may hide cross-workflow invariants that become inconsistent if translated independently.
- Weave and publish can touch external content or communications; the Codex versions must preserve explicit authorization boundaries.
- Compilation depends on optional local tools and must degrade safely without claiming artifacts were produced.
- The existing Pro manifest version change predates this branch and must remain preserved without being misattributed.

## Verification

- `make check`: passed; lifecycle regressions, PR version policy tests, and both plugin validators passed.
- All ten Author skills passed `quick_validate.py` through an isolated PyYAML environment.
- Bundled JavaScript assets passed `node --check`; JSON artifacts passed `jq` validation.
- `git diff --check` passed, and the installed Author cache matched plugin source version `0.1.0+codex.20261026023711`.

## Related ADRs

- `doc/decisions/003-package-author-as-a-standalone-codex-plugin.md`
