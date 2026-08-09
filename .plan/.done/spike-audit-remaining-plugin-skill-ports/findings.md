# Findings: Remaining Plugin and Skill Ports

## Baseline

The source marketplace at `~/.claude/plugins/marketplaces/ccplugins` declares three plugins: `pro`, `author`, and `clip`. This Codex repository declares only `pro` and contains 27 Codex skills.

## Missing Pro command capabilities (23 of 50)

- `app-icon`
- `bip`
- `bip-setup`
- `bounty-hunter`
- `bounty-recon`
- `bounty-scout`
- `content-fight`
- `copy-questions`
- `demo`
- `dev-setup`
- `evaluate-framework`
- `git-main`
- `og`
- `permissionless-proof`
- `product-brief`
- `product-pitch`
- `product-validate`
- `react-to-next`
- `rules`
- `rules-install`
- `scaffold-chrome-extension`
- `social`
- `supabase-local`

The other 27 command capabilities have Codex skill directories after dotted-to-kebab name normalization.

## Unported reusable Pro skills (12)

- `app-icon`
- `attio`
- `backlog-resolve`
- `build-in-public`
- `chrome-extension`
- `code-quality`
- `content-retriever`
- `error-tracking`
- `frontend-design`
- `gh-pages`
- `product-brief`
- `supabase-local`

These should not automatically become 12 additional user-facing skills. Several are implementation references for missing commands; the port should merge each reference into its public Codex workflow where that produces a self-contained skill. `backlog-resolve` and `code-quality` need a semantic comparison with already-ported workflows before deciding whether they are true gaps.

## Entirely unported plugins

### Author

Ten command capabilities: `chapter`, `compile`, `init`, `intent`, `publish`, `revise`, `status`, `targets-edit`, `targets`, and `weave`. It also carries plugin-wide `CLAUDE.md` guidance that must be adapted, not copied verbatim as runtime configuration.

### Clip

Six public capabilities: `content`, `content-headline`, `content-screenshot`, `content-sentiment`, `content-summary`, and `content-usecases`. Claude stores each capability twice—as a command and reusable skill—so Codex should generally use six canonical skills rather than twelve artifacts. Clipboard and web/screenshot integrations require explicit compatibility testing.

## Supporting Pro artifacts not ported

- Two agents: `build-in-public` and `chrome-extension`.
- Two hooks plus `hooks.json`: checkpoint and error capture.
- Two report templates: handoff and security reports.
- Nine MCP integrations: Playwright, Context7, Supabase, Chrome DevTools, Figma, Notion, shadcn-ui, Ollama, and Attio.
- One Playwright wrapper script and plugin-wide `CLAUDE.md` guidance.

The templates' effects may already be embedded in ported skills and should be diffed semantically before copying. MCP entries must be evaluated against Codex-native plugins/connectors and security expectations; they should not be bulk-copied.

## Porting complexity

- Lower adaptation: `demo`, `git-main`, `product-brief`, `product-pitch`, `product-validate`, and most Author workflows.
- Moderate adaptation: build-in-public, bounty, framework evaluation, React-to-Next, Chrome extension, Supabase, social/OG, and rules workflows because they write projects, use external CLIs, or refer to Claude-specific configuration.
- Higher adaptation: `app-icon` (image generation backend), `content-fight` (dual-agent loop), `permissionless-proof` (Playwright and shadcn MCPs), Clip screenshot/web extraction, hooks, and MCP packaging.

## Recommendation

Promote three implementation backlog items. Start with Author or the lower-adaptation Pro group for quick parity gains; handle Clip and integration-heavy Pro capabilities after defining Codex-native browser, clipboard, image, hook, and MCP policies.
