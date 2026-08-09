# Audit Remaining Plugin and Skill Ports

## Uncertainty

Which capabilities in the local `ccplugins` Claude marketplace have not yet been ported to this Codex plugin repository, and what Codex-specific adaptation will they require?

## Timebox

One focused repository and local-marketplace inventory. No production implementation or source copying is in scope.

## Success criteria

- Identify every source plugin absent from the Codex repository.
- Compare Pro command capabilities after normalizing Claude dotted names to Codex kebab-case names.
- Inventory reusable skills and supporting assets that are not represented in Codex.
- Separate straightforward content ports from capabilities requiring tool, hook, MCP, or runtime adaptation.
- Produce a discard, promote, or merge recommendation with explicit remaining uncertainty.

## Options considered

1. Port only the missing Pro commands.
2. Port all three source plugins and preserve their existing boundaries.
3. Selectively consolidate command/skill duplicates while preserving the three plugin boundaries.

## Evidence needed

- Codex repository plugin and skill directories.
- The local `ccplugins` marketplace manifest and plugin manifests.
- Source command, skill, agent, hook, template, and MCP inventories.
- Git history, existing planning records, and ADRs.

## ADR review

No ADR directory or ADR files exist in this repository. Existing completed plans concern GitHub authentication and plugin cache lifecycle; neither constrains capability selection or plugin boundaries.

## Commands and observations

- `git status --short --branch`: found one pre-existing manifest cachebuster modification; preserved unchanged.
- `git switch -c spike/audit-remaining-plugin-skill-ports`: created the mandatory spike branch.
- `find` inventories of the Codex repo and local Claude marketplace established plugin and artifact counts.
- Normalized Claude command names by replacing `.` with `-`, then compared them with Codex skill directory names using `comm`.
- One inspection loop accidentally assigned to zsh's special `path` array, hiding commands from `PATH`; it made no writes and was rerun safely. A second header-filter attempt used an incorrect absolute `rg` path and was rerun with `grep`.

## Result

See `findings.md`.

## Recommendation

**Promote.** Create separate implementation work for the remaining Pro capabilities, the Author plugin, and the Clip plugin. Preserve plugin boundaries, but consolidate duplicate Claude command/skill representations into one Codex skill per user-facing capability.

## Remaining uncertainty

- Whether every legacy capability is still desirable; this inventory establishes parity gaps, not product priority.
- Which of the nine Pro MCP servers should be bundled versus satisfied by installed Codex plugins/connectors.
- Whether Claude hooks should be omitted, translated into repository automation, or implemented through a future Codex hook mechanism.
- Clipboard and browser behavior needs platform-aware acceptance tests before Clip implementation.
