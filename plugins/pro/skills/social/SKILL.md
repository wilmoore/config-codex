---
name: social
description: Audit and implement complete website social-sharing metadata, including Open Graph, Twitter/X cards, favicons, touch icons, canonical URLs, and appropriate structured data. Use when the user invokes $pro:social or requests a full social/SEO preview setup.
---

# Pro Social

Audit first. Detect framework/version, routing model, metadata APIs, public URL configuration, existing title/description/canonical tags, Open Graph and Twitter/X cards, favicon/touch-icon assets, manifest, robots/sitemap, JSON-LD, brand sources, and current rendered head output. Separate missing, invalid, duplicated, stale, and route-specific findings.

Present a scoped implementation plan. Use `$pro:og` guidance for preview-image work. Ask before replacing existing visual assets or introducing generated images. Derive claims and identity from repository/user evidence; never invent handles, logos, ratings, organization facts, production domains, or social accounts.

Implement metadata through the framework's supported mechanism, with verified absolute URLs and route-aware overrides. Add only JSON-LD types supported by page content and authoritative facts. Escape serialized structured data safely. Generate favicon/touch variants from the approved source while preserving transparency and platform conventions.

Verify build/typecheck, rendered tags, canonical consistency, image responses/dimensions/file sizes, icon discovery, JSON-LD syntax, duplicate tags, and representative routes. Use current platform validators or preview tools when available. Report changed files, before/after audit, unsupported claims left blank, cache caveats, and manual production checks.
