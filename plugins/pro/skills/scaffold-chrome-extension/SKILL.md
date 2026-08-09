---
name: scaffold-chrome-extension
description: Scaffold a new Manifest V3 Chrome extension or repair a partial extension project with production-oriented structure, permissions, testing, and publishing guidance. Use when the user invokes $pro:scaffold-chrome-extension or asks to create or complete a Chrome extension codebase.
---

# Pro Scaffold Chrome Extension

Detect greenfield versus delta mode. Read repository instructions and inspect manifests, package manager, framework, source layout, build tooling, extension contexts, and existing files. In a non-empty project, never replace files silently; present a delta and conflict plan first.

Clarify extension name, purpose, required browser surfaces, host access, data handling, UI framework, target browsers, and publishing intent. Derive the minimum Manifest V3 permissions and explain each one. Avoid broad host permissions, remote code, unsafe HTML, embedded credentials, and unnecessary background lifetime.

## Scaffold

Create a coherent project using established repository conventions or a maintained Vite/CRXJS TypeScript setup when greenfield and approved. Include only required contexts: service worker, popup, options, side panel, new tab, content scripts, or offscreen documents. Add typed message boundaries, asset paths, environment handling, lint/typecheck/build scripts, basic tests, and development/publishing documentation.

Ask before dependency installation or Git initialization. In delta mode, add selected missing pieces and preserve local customizations. Do not auto-generate store credentials or publish.

## Verify

Run manifest validation, typecheck, lint, tests, and production build. Inspect the packaged output for missing files, invalid paths, forbidden remote code, excessive permissions, and accidental secrets. Exercise load-unpacked behavior when browser automation is available, including service-worker errors and each declared UI surface.

Report the exact reload requirement: UI refresh for isolated UI changes, extension reload for scripts, and remove/re-add only when manifest/build identity changes require it. Finish with build output, verification evidence, privacy/store requirements, and next commands.
