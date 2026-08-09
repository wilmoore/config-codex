# Pro Capability Port Map

## Public workflows

| Source capability | Codex skill | Adaptation group | Status | Primary adaptation |
|---|---|---|---|---|
| `app.icon` | `app-icon` | integration-heavy | implemented | Use Codex image generation and explicit asset writes. |
| `bip` | `bip` | moderate | implemented | Replace Claude agents with Codex-native research and drafting. |
| `bip.setup` | `bip-setup` | moderate | implemented | Preserve configuration safely without hidden hooks. |
| `bounty.hunter` | `bounty-hunter` | moderate | implemented | Use current web/GitHub evidence and bounded project writes. |
| `bounty.recon` | `bounty-recon` | moderate | implemented | Normalize competitive research and citations. |
| `bounty.scout` | `bounty-scout` | moderate | implemented | Adapt multi-source discovery to available connectors and web tools. |
| `content-fight` | `content-fight` | integration-heavy | implemented | Replace dual-agent assumptions with supported iteration or optional delegation. |
| `copy.questions` | `copy-questions` | integration-heavy | implemented | Adapt content retrieval and clipboard behavior with approvals. |
| `demo` | `demo` | lower | implemented | Track processes, avoid implicit installs, support Codex plugins. |
| `dev.setup` | `dev-setup` | moderate | implemented | Detect package managers and gate installations/config writes. |
| `evaluate.framework` | `evaluate-framework` | moderate | implemented | Use temporary clones, primary evidence, and Codex artifact comparisons. |
| `git.main` | `git-main` | lower | implemented | Require exact confirmation and verify every destructive transition. |
| `og` | `og` | moderate | implemented | Consolidate under social metadata while preserving direct invocation. |
| `permissionless-proof` | `permissionless-proof` | integration-heavy | implemented | Replace Claude browser/MCP assumptions with available Codex tooling. |
| `product.brief` | `product-brief` | lower | implemented | Collapse command and reusable skill into one canonical skill. |
| `product.pitch` | `product-pitch` | lower | implemented | Preserve evidence, distinguish placeholders, gate clipboard writes. |
| `product.validate` | `product-validate` | lower | implemented | Require current research, direct citations, and explicit uncertainty. |
| `react.to.next` | `react-to-next` | moderate | implemented | Preserve behavior with framework-aware migration checks. |
| `rules` | `rules` | moderate | implemented | Translate Claude rule discovery to repository instruction files. |
| `rules.install` | `rules-install` | moderate | implemented | Gate writes outside the repository and avoid overwriting instructions. |
| `scaffold.chrome-extension` | `scaffold-chrome-extension` | moderate | implemented | Adapt templates and browser-extension verification. |
| `social` | `social` | moderate | implemented | Coordinate social metadata without unsupported MCP assumptions. |
| `supabase.local` | `supabase-local` | moderate | implemented | Preserve safe port allocation and local-service lifecycle. |

## Reusable source material

| Source skill/artifact | Codex destination | Decision |
|---|---|---|
| `app-icon` | `app-icon` | Merge guidance and preserve applicable license material. |
| `attio` | integration assessment | Do not expose a public skill without a supported Codex connector/tool role. |
| `backlog-resolve` | `backlog-resume` and backlog workflows | Compare semantics; do not create a duplicate public command by default. |
| `build-in-public` | `bip`, `bip-setup` | Split execution from setup while sharing concise conventions where useful. |
| `chrome-extension` | `scaffold-chrome-extension` | Merge reusable extension guidance into the public scaffold workflow. |
| `code-quality` | audits and `quality-gate` | Reuse only missing invariants; avoid a synonymous public skill. |
| `content-retriever` | `copy-questions` and research workflows | Extract safe retrieval guidance without implicit clipboard/network writes. |
| `error-tracking` | workflow error protocol | Reconcile with existing plan error files; do not install Claude hooks. |
| `frontend-design` | proof and migration workflows | Reuse visual-quality guidance where those skills need it. |
| `gh-pages` | proof publishing | Keep deployment logic with the workflow that owns the generated proof. |
| `product-brief` | `product-brief` | Merged into the canonical skill in the first batch. |
| `supabase-local` | `supabase-local` | Merge reusable local-service guidance into the public skill. |

## Supporting artifacts

- Translate the two source agents into skill-local instructions or Codex agent metadata only when they provide a distinct supported role.
- Reuse report templates only when current audit/handoff outputs lack their semantic structure.
- Do not copy Claude hooks or `hooks.json`; evaluate whether existing `.plan` checkpoint/error conventions cover their intent.
- Do not bulk-copy `.mcp.json`; assess each integration against installed Codex plugins, connectors, security, and transport support.
- Do not copy the Playwright wrapper unless a Codex workflow demonstrates a concrete need that browser tooling does not already satisfy.
- Adapt plugin-wide `CLAUDE.md` rules into individual skills or repository guidance only when they remain relevant.
