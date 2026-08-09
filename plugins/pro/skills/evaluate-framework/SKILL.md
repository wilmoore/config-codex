---
name: evaluate-framework
description: Compare an external framework, plugin, skill pack, or rules repository with the current project and produce an evidence-backed adoption report. Use when the user invokes $pro:evaluate-framework or asks for a structured capability and architecture comparison.
---

# Pro Evaluate Framework

When the evaluation will write a repository report, create and switch to `spike/evaluate-<short-name>` before investigating. Preserve unrelated changes and stop if a safe branch cannot be created. For a read-only answer explicitly requested without repository writes, remain read-only.

Resolve the exact source repository and comparison target. Clone external code into a fresh system temporary directory with bounded history; never clone into the project or execute the external project. Gather current metadata from primary sources: canonical URL, description, license, first commit, recent activity, languages, and release state. Clearly timestamp volatile metadata.

## Analyze

Detect the source artifact type and inventory its commands, skills, agents, hooks, apps, MCP integrations, rules, manifests, scripts, and templates. Inventory the corresponding surfaces in the current project. Read implementations for semantically plausible matches rather than comparing names alone.

Classify each capability as full, partial, missing, or not applicable. For every non-full result, explain behavioral differences, dependencies, security implications, maintenance cost, and evidence paths. Compare architecture, distribution model, instruction hierarchy, tool assumptions, and lifecycle—not only file counts.

Rank recommendations by value, effort, compatibility, and risk. Distinguish direct ports, adapted ports, concepts already covered differently, and items to skip. Suggest ADRs and backlog entries without creating them unless the user separately authorizes those writes.

## Report

Write `doc/frameworks/<short-name>.md` with source/date metadata, architecture summary, capability matrix, detailed gaps, recommendations, skipped items, suggested decisions, and source links. Never copy third-party implementation content into the report beyond short necessary excerpts; preserve licenses and attribution. Remove the temporary clone when no longer needed. Report the analysis counts, strongest opportunities, major incompatibilities, and output path.
