# Supporting Artifact Reconciliation

| Source artifact | Decision | Codex destination or rationale |
|---|---|---|
| `agents/build-in-public.md` | Merge | Its drafting role is covered by `bip` and `bip-setup`; no separate hidden agent is required. |
| `agents/chrome-extension.md` | Merge | Manifest, lifecycle, reload, and publishing guidance is embedded in `scaffold-chrome-extension`. |
| `hooks/checkpoint.sh` | Skip | Pro planning workflows already use explicit `checkpoint.json` state where needed; Codex plugin hook parity is not established. |
| `hooks/error-capture.sh` and `hooks.json` | Skip | Existing Pro workflows define visible `errors.json` strike handling; automatic shell interception would be runtime-specific and surprising. |
| Handoff report template | Covered | `handoff` already defines the required evidence-backed report structure. |
| Security report template | Covered | `audit-security` already defines the security report and backlog workflow. |
| Playwright wrapper | Skip | New skills request available browser automation without hard-coding one MCP transport or wrapper. |
| Playwright MCP | Runtime capability | Use available browser tooling; do not bundle an assumed server. |
| Context7 MCP | Runtime capability | Use official documentation and installed tools; no hard dependency is needed. |
| Supabase MCP | Runtime capability | `supabase-local` uses the supported CLI locally and gates remote operations. |
| Chrome DevTools MCP | Runtime capability | Browser-oriented skills use it when available without requiring it. |
| Figma MCP | Existing plugin | Installed Figma plugin skills already govern Figma work; do not duplicate configuration. |
| Notion MCP | Runtime capability | No ported public workflow requires a hard Notion dependency. |
| shadcn-ui MCP | Skip | `permissionless-proof` selects repository-supported UI tooling rather than requiring shadcn. |
| Ollama MCP | Skip | No ported workflow requires a local model server. |
| Attio MCP and reusable skill | Defer | No public Pro workflow owns this integration; add only with a concrete supported connector use case. |
| `backlog-resolve` reusable skill | Covered | `backlog-resume`, `pr-merged`, and related workflows already reconcile and resolve backlog items with stronger evidence rules. |
| `code-quality` reusable skill | Covered | `audit-quality` and `quality-gate` cover assessment and enforcement without a duplicate public surface. |
| `content-retriever` reusable skill | Merge | Current browsing rules are embedded in `bounty-*`, `product-validate`, and authorized proof acquisition. |
| `error-tracking` reusable skill | Covered | Existing Pro work/resume skills own visible strike and checkpoint behavior. |
| `frontend-design` reusable skill | Merge | Its quality intent is represented in `permissionless-proof`, `og`, `social`, and migration verification. |
| `gh-pages` reusable skill | Merge | Optional deployment is owned by `permissionless-proof` with explicit repository and visibility approval. |
| Plugin-wide `CLAUDE.md` | Adapt | Portable guidance became `assets/project-guidance.md`, installed as a bounded optional `AGENTS.md` block. |

No source MCP, hook, agent, template, or wrapper file is copied merely for inventory parity. Every included behavior has a public owner and a Codex-native authorization boundary.
