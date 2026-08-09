---
name: app-icon
description: Design, generate, integrate, and verify application icons for iOS, macOS, Android, Expo, and web projects. Use when the user invokes $pro:app-icon or asks to create or replace an app icon with platform-correct assets.
---

# Pro App Icon

Inspect the project type, platform manifests, existing icon catalogs, brand assets, background requirements, build tooling, and repository instructions. Ask for the app purpose, name, desired symbolism, visual direction, platforms, and whether an existing logo must be preserved. Do not replace existing assets without showing the target paths and obtaining approval.

Propose two or three concise icon directions with a generation prompt, foreground/background strategy, and small-size legibility rationale. Avoid text, trademarks the user does not control, copyrighted characters, overly fine detail, transparency where the platform forbids it, and OS-owned visual effects baked into source artwork.

Use Codex's installed `imagegen` capability for raster generation or editing. Do not call arbitrary local image servers or infer API keys. Generate a high-resolution square master, inspect it visually, and iterate only on concrete defects. Preserve the original generated master separately from derived platform sizes.

## Integrate

Generate platform assets using existing repository tooling when available:

- iOS/macOS: preserve asset-catalog conventions, required scales, color space, and macOS iconset/ICNS generation;
- Android: create adaptive foreground/background layers with safe-zone padding plus required legacy fallbacks;
- Expo/React Native: update verified manifest fields without dropping unrelated configuration;
- web/PWA: create favicon and manifest sizes only when requested or already supported.

Use deterministic image tooling for resizing; never stretch, crop critical content, or upscale a low-resolution source without disclosure. Keep source attribution and the bundled `LICENSE.txt` when adapted source material requires it.

Verify dimensions, formats, alpha rules, manifest/catalog syntax, build checks, and representative rendered sizes. Report generated and replaced files, backups, commands, visual caveats, and any platform cache/reinstall step.
