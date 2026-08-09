---
name: react-to-next
description: Plan and execute a behavior-preserving migration from a React SPA to Next.js with explicit route, rendering, data, styling, and build verification. Use when the user invokes $pro:react-to-next or asks to migrate an existing React application to Next.js.
---

# Pro React to Next

Verify a React application root and read repository instructions. Inventory the package manager, build tool, React version, TypeScript, routes, state, data fetching, styling, tests, environment variables, assets, browser APIs, service workers, deployment configuration, and current build behavior. If Next.js already exists, clarify the requested migration boundary.

Create a route manifest covering static, nested, dynamic, optional, catch-all, redirects, query-driven views, and fallback routes. Record the existing URL behavior and flag low-confidence routes for user confirmation. Select App Router by default only when it preserves behavior; explain when Pages Router or a staged hybrid is safer.

Before mutation, present the router choice, route mapping, client/server boundary strategy, dependency changes, environment-variable mapping, deployment impact, risks, and verification plan. Ask for approval before dependency installation. Create a dedicated feature branch before writing when the repository is on its default branch.

## Migrate incrementally

Preserve functional parity over stylistic rewrites. Migrate shared layout/providers first, then routes in coherent groups. Mark client components only where browser APIs, state, effects, or client libraries require them. Preserve styling and assets; translate public environment variables deliberately and never expose secrets. Replace routing APIs, navigation, metadata, and data fetching with the chosen router's supported patterns.

Do not weaken scripts with `|| true`, delete the original app before parity is demonstrated, or silently upgrade unrelated dependencies. Keep a migration record under `.plan/` with the route manifest, decisions, completed groups, and known gaps.

## Verify parity

Run install, typecheck, lint, unit tests, and production build using repository commands. Exercise every known route—including direct loads, dynamic values, fallback/404 behavior, navigation, refresh, and query state—with browser automation when available. Check console and network errors, responsive states, forms, auth boundaries, and critical data flows. Compare against the original application or recorded evidence. Report any route or behavior not verified; never claim guaranteed parity from a successful build alone.
