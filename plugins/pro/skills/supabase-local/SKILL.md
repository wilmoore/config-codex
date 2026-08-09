---
name: supabase-local
description: Inspect, initialize, configure, start, stop, and verify a repository's local Supabase stack with conflict-aware ports. Use when the user invokes $pro:supabase-local or asks to manage local Supabase development services.
---

# Pro Supabase Local

Begin read-only. Check repository instructions, Supabase CLI and Docker versions, daemon health, `supabase/config.toml`, current Supabase status, running project containers, occupied configured ports, and uncommitted changes. Report pass, warning, failure, or skipped for each prerequisite without exposing keys or connection passwords.

If already initialized and running, report sanitized service URLs and finish unless the user requested another action. Ask before `supabase init`, configuration writes, Docker lifecycle changes, resets, migrations, linking, or remote operations.

## Initialize or repair

When initialization is approved, run the supported CLI initializer and inspect its generated configuration before editing. Preserve unknown settings and comments where practical. Choose a free port family dynamically from local evidence, keeping the standard service offsets internally consistent. Verify every candidate port immediately before writing; never stop another project's service automatically.

When repairing conflicts, identify the exact owning process/container and offer either a new port family or user-directed cleanup. Never recommend broad Docker pruning as an automatic fix.

## Start and verify

Start only after approval. Capture CLI output, then verify `supabase status`, expected containers, API health, database reachability using non-destructive checks, and Studio/Inbucket endpoints when enabled. Sanitize credentials from all user-facing output. If startup partially fails, report the failing service and logs, then stop only services started by this workflow when rollback is safer or the user requests it.

Treat `supabase db reset`, remote linking, migration push, secret changes, and production operations as separate destructive or external actions requiring exact targets and explicit confirmation. Finish with current state, sanitized local endpoints, config path, port family, processes started/stopped, and useful everyday commands.
