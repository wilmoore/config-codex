# 001. Port Legacy Workflows as Codex-Native Skills

Date: 2026-08-09

## Status

Accepted

## Context

The legacy Pro plugin exposed commands, reusable skills, agents, hooks, templates, wrapper scripts, and MCP declarations shaped around another agent runtime. Directly copying those artifacts would duplicate public capabilities, preserve unsupported tool assumptions, and create hidden runtime dependencies.

## Decision

Represent each user-facing capability as one canonical, self-contained Codex skill with skill-local agent metadata. Merge reusable guidance into the public skill that owns the behavior. Treat browser, image, connector, and MCP capabilities as optional runtime capabilities unless a concrete supported dependency is required. Do not copy hooks, agents, templates, wrappers, or MCP declarations merely for inventory parity; record an explicit merge, coverage, runtime, defer, or skip decision for each.

## Consequences

- The Pro plugin has a clear public surface without command/skill duplication.
- Skills degrade safely when optional integrations are unavailable.
- Porting requires semantic adaptation and explicit authorization boundaries rather than mechanical conversion.
- Supporting source artifacts may be omitted when existing Codex workflows already cover their intent.

## Alternatives Considered

- Copy every legacy artifact and preserve the original directory model.
- Expose reusable source skills as additional public Codex skills.
- Bundle every legacy MCP and wrapper as a hard plugin dependency.

## Related

- Planning: `.plan/.done/feat-feature-port-remaining-pro-workflows/`
