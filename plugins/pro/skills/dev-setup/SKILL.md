---
name: dev-setup
description: Configure safe, discoverable local development-server management for a Node.js repository. Use when the user invokes $pro:dev-setup or asks to standardize multiple local server commands, ports, status, logs, and cleanup.
---

# Pro Dev Setup

Inspect before writing. Require a Node.js manifest, detect the package manager from lockfiles, read repository instructions, inventory existing development scripts, and check for an existing `.dev/` convention or `bin/dev.*` implementation. If a server manager already exists, preserve it and propose a compatible update; never overwrite it silently.

Present a concrete setup plan and ask before creating files or installing dependencies. Prefer the repository's language and runtime; do not impose TypeScript or a third-party notification dependency when the project cannot already run it. Reuse an existing server-management package when documented instead of inventing a large embedded CLI.

## Configure

Create the smallest maintainable implementation that provides:

- a checked-in server configuration under `.dev/`;
- stable, semantic server names such as `web`, `api`, `worker`, or package names—never the ambiguous name `dev`;
- commands for start, stop, restart, status, and log discovery;
- PID/session tracking and graceful cleanup;
- dynamically selected non-conflicting loopback ports, persisted in configuration;
- stdout/stderr logs or the repository's existing logging path, without hidden global state.

Include only true server scripts (`dev`, qualifying `start`/`serve`/`preview`, and explicit app-targeted scripts). Exclude builds, tests, database administration, migrations, and unrelated tools. Detect occupied ports with platform-appropriate read-only checks; never kill the occupying process automatically.

Merge manifest scripts and dependencies without deleting unknown fields. Use the detected package manager and ask before installing. Do not hardcode an absolute project path, user home, IP address, or globally shared port.

## Verify

Validate configuration syntax, CLI help, status with nothing running, one representative start/readiness/status/stop cycle, cleanup after failure, and existing project checks. Stop processes started by the workflow unless the user explicitly asks to keep them. Document exact commands, configuration, log locations, and limitations in `.dev/README.md` only when the setup was actually installed.
