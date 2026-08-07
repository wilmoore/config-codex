---
name: roadmap
description: Generate an evidence-based development roadmap dashboard from Git, pull requests, planning artifacts, and backlog state. Use when the user invokes $pro:roadmap or asks for a current project delivery roadmap.
---

# Pro Roadmap

Read project state without modifying it. Gather the current branch and dirty state, recent and merged work, open pull requests when GitHub access exists, `.plan/backlog.json`, active planning directories, blocked items, and relevant ADRs.

Organize the dashboard into:

- Now: in-progress items and active branches;
- Next: open must/high-priority work sorted by phase, severity, and age;
- Later: should/could items grouped by category;
- Blocked: reasons, dependencies, and stale work;
- Recently delivered: resolved backlog items and merged PRs;
- Risks and decisions: major dependencies, missing data, and relevant ADR constraints.

Use only verifiable dates and states. Label inferred sequencing and avoid inventing deadlines. Include counts by status, category, phase, and severity where useful.

Display the roadmap and save `roadmap-<project>-<timestamp>.md` in the system temp directory. Opening it in a browser/editor or copying it to the clipboard requires explicit approval.
