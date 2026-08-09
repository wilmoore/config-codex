---
name: permissionless-proof
description: Rebuild an authorized public website as an evidence-backed frontend proof, verify structural and visual parity, then optionally add clearly separated polish and deployment. Use when the user invokes $pro:permissionless-proof or asks for a demonstrable website recreation they own or are authorized to reproduce.
---

# Pro Permissionless Proof

Require the exact source URL and confirm the user owns the site or is authorized to reproduce it. Refuse credential bypass, auth-wall circumvention, private data extraction, deceptive impersonation, or copying protected content beyond the authorized purpose. Respect access controls and do not submit forms, create accounts, or trigger side effects during acquisition.

Choose an explicit output directory outside existing projects unless the user selects a safe target. Inspect it before writing and never overwrite a non-empty directory without a reviewed delta. Ask before dependency installation, browser downloads, Git initialization, repository creation, deployment, or clipboard writes.

## Acquire evidence

Use available browser automation and ordinary web access; do not require a particular MCP server. Record viewport sizes, screenshots, DOM structure, routes, navigation, interactions, form behavior without submission, typography, spacing, colors, responsive transitions, animations, assets, accessibility semantics, and console/network errors. Download only assets the user is authorized to reuse; otherwise create placeholders or original alternatives and disclose them.

Create an evidence index that maps each observed element and interaction to its source route and capture. Detect auth walls or blocked content and stop rather than guessing.

## Build parity first

Use the simplest repository-appropriate frontend stack. Reproduce the verified structure, responsive layout, navigation, and interactions before adding enhancements. Keep a route/interaction manifest and distinguish exact matches, approximations, and omissions. Preserve attribution required by licenses.

Run typecheck, lint, tests, production build, and browser checks. Compare representative source and proof screenshots plus DOM landmarks. Structural checks and image similarity are evidence, not a substitute for inspecting functional behavior. Iterate on the largest measured mismatches with a bounded loop; never claim parity while known failures remain.

## Elevate separately

After parity is documented, ask whether to add original polish. Keep elevation commits and evidence separate so improvements are not misrepresented as source parity. Preserve accessibility, performance, reduced-motion behavior, and responsive correctness.

## Output and deploy

Generate a README and machine-readable proof metadata with source URL, authorization assertion, capture time, evidence, routes, commands, parity limitations, original-versus-reused assets, and elevation changes. Deployment is optional and requires explicit approval of the repository/account, visibility, branch, and public URL. Verify the live deployment and never publish copied private or unauthorized material.

Report output path, evidence coverage, checks, parity gaps, enhancements, processes cleaned up, and deployment state. Do not use `permissionless` as permission to ignore ownership, privacy, platform terms, or user authorization.
