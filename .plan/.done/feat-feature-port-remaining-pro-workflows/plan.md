# Port Remaining Pro Workflows and Reusable Skills

## Requirements

- Port the 23 missing public Pro command capabilities as self-contained Codex skills.
- Assess the 12 unported reusable Claude skills and merge their useful guidance into public workflows where appropriate.
- Assess the two agents, hooks, report templates, nine MCP integrations, wrapper script, and plugin-wide guidance for Codex-native equivalents.
- Preserve capability intent while replacing Claude-specific tools, paths, variables, hooks, and invocation semantics.
- Keep the Pro plugin manifest, marketplace metadata, agent declarations, documentation, and lifecycle tests consistent.

## Dependencies

- Source inventory: `.plan/.done/spike-audit-remaining-plugin-skill-ports/findings.md`.
- Source marketplace: `~/.claude/plugins/marketplaces/ccplugins` when available.
- Existing Pro skill conventions under `plugins/pro/skills/`.
- Plugin validation and cachebuster helpers used by the repository lifecycle scripts.

## Decisions

- Preserve one canonical Codex skill per user-facing capability rather than copying duplicate Claude command and reusable-skill artifacts.
- Group implementation by adaptation risk: lower-adaptation workflows first, then moderate, then integration-heavy workflows.
- Treat Claude hooks, agents, MCP declarations, and wrapper scripts as compatibility decisions; include only artifacts with a safe Codex-native role.
- Keep Author and Clip out of scope because backlog items #5 and #6 own those plugin ports.
- No project ADR currently constrains the port; reassess ADR needs if the implementation establishes a durable plugin-wide integration policy.

## Steps

- [x] Inventory and semantically map all 23 public workflows and 12 reusable skills to Codex artifacts.
- [x] Port the lower-adaptation workflow group and add agent metadata.
- [x] Port moderate-adaptation workflows with Codex-native tool and safety instructions.
- [x] Port integration-heavy workflows only after resolving image, browser, hook, MCP, and external-service compatibility.
- [x] Reconcile reusable skills, agents, templates, hooks, MCP declarations, scripts, and plugin-wide guidance.
- [x] Update plugin manifest/cachebuster and marketplace metadata as required.
- [x] Extend lifecycle tests to cover skill inventory, manifests, and critical behavioral invariants.
- [x] Run validation, regression tests, diff checks, and targeted manual review.

## Risks

- The source capabilities may assume Claude-only tools or unsafe implicit permissions.
- Bulk textual conversion could preserve invalid paths, environment variables, or invocation syntax.
- Overlapping command and reusable-skill definitions could create duplicated or conflicting Codex skills.
- Bundling all integration artifacts without compatibility evidence could make the plugin fragile or insecure.
- The broad scope can become difficult to review; keep each capability group internally coherent and independently verifiable.

## Verification

- Validate every skill frontmatter and agent declaration.
- Assert the expected public skill inventory and absence of Claude-only runtime references.
- Run `make check` and `git diff --check`.
- Exercise any repository-provided plugin install/verification workflow when source validation passes.

### Lower-adaptation batch

- Added canonical `demo`, `git-main`, `product-brief`, `product-pitch`, and `product-validate` skills with generated agent metadata.
- Added `.plan/.done/feat-feature-port-remaining-pro-workflows/source-map.md` covering all 23 public workflows, 12 reusable skills, and supporting artifacts.
- Each new skill passed `quick_validate.py`.
- `make check` and `git diff --check` passed.
- A targeted scan found no Claude-only runtime syntax in the new skill files.

### Repository and setup batch

- Added `dev-setup`, `evaluate-framework`, `react-to-next`, `rules`, `rules-install`, and `supabase-local` with generated agent metadata.
- Adapted global Claude rule symlinks into an optional bounded `AGENTS.md` managed block at `plugins/pro/assets/project-guidance.md`.
- Added safeguards for dependency installs, external clones, route-parity claims, instruction-file preservation, Docker lifecycle, ports, and destructive Supabase operations.
- Each new skill passed `quick_validate.py`.
- `make check`, `git diff --check`, and a targeted Claude-runtime syntax scan passed.

### Publishing, bounty, social, and extension batch

- Added `bip`, `bip-setup`, `bounty-hunter`, `bounty-recon`, `bounty-scout`, `og`, `social`, and `scaffold-chrome-extension` with generated agent metadata.
- Required current primary evidence for bounty availability and competition, with separate claim and submission checkpoints.
- Kept content approval separate from external posting and prohibited storing social credentials in build-in-public configuration.
- Adapted social assets to available image-generation or repository-native workflows without invented brand facts.
- Added permission-minimizing Manifest V3 scaffolding and explicit extension reload guidance.
- Each new skill passed `quick_validate.py`; `make check`, `git diff --check`, and targeted Claude-runtime syntax scans passed.

### Integration-heavy and artifact-reconciliation batch

- Added `app-icon`, `content-fight`, `copy-questions`, and `permissionless-proof` with generated agent metadata.
- Preserved the app-icon source license and routed generation through Codex's installed `imagegen` capability.
- Bounded adversarial content iteration, gated clipboard writes, and required ownership or authorization for website proofs.
- Recorded decisions for all source agents, hooks, templates, MCP integrations, wrapper scripts, reusable skills, and plugin-wide guidance in `supporting-artifacts.md`.
- Confirmed the plugin contains all 50 expected public skills: 27 existing plus 23 ports.
- Each final-batch skill passed `quick_validate.py`; `make check` and `git diff --check` passed.
- Refreshed the development cachebuster to `0.3.0+codex.20260809222019`, reinstalled `pro@personal`, and verified the installed cache matches the source.
- CodeRabbit's legacy `--prompt-only` option was unavailable; the documented `review --agent --base main` replacement reached analysis but exited without stored findings, so no CodeRabbit findings were available to act on.

### CodeRabbit review policy correction

- Added a shared `plugins/pro/references/coderabbit-review.md` policy used by `feature`, `bug`, `chore`, `refactor`, and `spike`.
- Replaced every obsolete `coderabbit --prompt-only` skill invocation with the supported `coderabbit review --agent --base <base-branch>` policy.
- Limited CodeRabbit to explicit requests, high-risk runtime changes, broad executable surfaces, substantial cross-boundary refactors, or unfamiliar integrations with concrete expected value.
- Required skips for low-value documentation, planning, content, data, operational-record, metadata, cachebuster, version-only, narrow well-tested, and disposable-spike changes.
- Limited reviews and retries so authentication, organization, quota, service, or empty-result failures do not block required local verification.
- Skipped CodeRabbit for this policy-only change because it modifies skill documentation and regression assertions with complete deterministic coverage.
- Affected skills passed `quick_validate.py`; `make check` and `git diff --check` passed.

## Deferred Issues

- Author plugin work remains backlog item #5.
- Clip plugin work remains backlog item #6.

## Related ADRs

- `doc/decisions/001-port-legacy-workflows-as-codex-native-skills.md`
- `doc/decisions/002-install-pro-guidance-as-managed-agents-block.md`

## Pull Request Preparation

- Archived the completed planning directory under `.plan/.done/feat-feature-port-remaining-pro-workflows/`.
- Captured the two durable architecture decisions above.
- Applied the automatic version policy: shipped plugin behavior on a `feat/*` branch requires a minor bump, so `0.3.0` became `0.4.0+codex.20260809223005`.
- Deferred Author and Clip ports remain represented by existing backlog items #5 and #6; no new `/pro:pr` backlog entries were needed.
