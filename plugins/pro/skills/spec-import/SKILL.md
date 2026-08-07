---
name: spec-import
description: Import a PRD or specification losslessly into .plan/specs, extract epics and stories with acceptance criteria and MoSCoW priority, and deduplicate them into the backlog. Use when the user invokes $pro:spec-import, says spec.import, or asks to ingest a spec.
---

# Pro Spec Import

This workflow persists input but does not create or switch branches or begin implementation.

Accept a readable file path or content supplied by the user. If neither exists, ask for the spec. Preserve the source text exactly. Extract a title from the first H1 or first non-empty line, read or initialize `.plan/specs/index.json`, increment its sequence, and assign `spec-NNN` plus a safe title slug.

Write the raw text to a temporary sibling file under `.plan/specs/`, then atomically rename it to `spec-NNN-<slug>.md`. Add an index entry containing ID, title, filename, source type, ISO import time, and extraction counts. Do not claim atomic persistence if the rename failed.

Parse conservatively:

- epics: explicit Epic H2, numbered H2 not labeled Story, or `[Epic]` H2;
- stories: “As a…”, Story/User story prefixes, or direct numbered children of an epic;
- acceptance criteria: AC/Acceptance prefixes, Given/When/Then, or direct checklist children; attach only to the nearest story;
- MoSCoW markers: MUST/M, SHOULD/S, COULD/C, WONT/W variants, case-insensitive. Remove markers from titles and store `phase` plus `phaseSource: "explicit"`.

Never create orphan acceptance criteria or reinterpret unstructured prose as requirements.

Initialize and validate `.plan/backlog.json`. For each epic and story, create a content-based fingerprint `spec|<spec-id>|<type>|<stable-hash>`, skip existing fingerprints, increment `lastSequence`, and append an open `feature` item with medium severity, `source: "$pro:spec-import"`, `sourceSpec`, null `sourceBranch`, timestamp, full contextual description, and optional explicit phase.

Update index counts only after successful backlog persistence. Report stored path, epics, stories, phase totals, added items, duplicates, and parse warnings. Direct the user to `$pro:backlog` to begin work.
