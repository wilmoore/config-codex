---
name: readme
description: Create or update an accurate project README in either full beautification or structure-preserving mode, with link validation and explicit review. Use when the user invokes $pro:readme or asks for a professional README.
---

# Pro README

Inspect Git state, repository instructions, README candidates, project metadata, source entry points, scripts, CI, license, contributing docs, and recent changes. If several READMEs are plausible and no path was provided, ask which one. Identify concrete undocumented behavior before proposing edits.

For an existing README, require a mode choice:

- **Beautify**: improve hierarchy and prose and add useful sections or approved badges;
- **Preserve structure**: keep section order and formatting, making only factual, link, version, grammar, and targeted documentation updates.

For a new README, recommend Beautify but confirm scope and project purpose first. Never invent installation commands, features, compatibility, metrics, license, or publishing status.

Validate internal paths and anchors locally. Validate external links and badge endpoints when network access is available; otherwise state that live validation was skipped. Present broken or redirected links and proposed remedies. Do not add decorative badges without user approval.

Before writing, show a concise change preview covering sections, badges, links, and substantive rewrites, and obtain approval for material restructuring. Apply the approved edit while preserving line endings and repository conventions. Re-check Markdown structure, internal links, code commands against manifests, and any external links that can be reached.

Report the target file, changes, validation performed, and unresolved links or unknowns. Do not claim rendering or links were verified when they were not.
