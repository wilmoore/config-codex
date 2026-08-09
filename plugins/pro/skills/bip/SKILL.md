---
name: bip
description: Review, edit, approve, and track a repository's build-in-public content queue. Use when the user invokes $pro:bip, asks what development moments are worth sharing, or wants drafts for X or LinkedIn based on verified project work.
---

# Pro Build in Public

Use `.plan/build-in-public/` for local state. Read `config.json` when present, pending drafts, posted history, recent Git evidence, completed plans, and release notes. If setup is missing, remain read-only and recommend `$pro:bip-setup` before creating configuration.

Show a compact dashboard: voice profile, capture threshold, pending count, posted count, and newest eligible development evidence. Never infer that content was posted from a missing draft or user silence.

For each proposed moment, require concrete evidence such as a merged feature, measurable fix, architectural choice, release, user outcome, or instructive failure. Skip routine commits, secrets, private customer information, security-sensitive details, and unverified claims. Draft platform-appropriate versions in the configured voice while preserving facts and uncertainty.

Offer actions to review, edit, approve, defer, reject, or mark an item posted. Write only after the user selects an action. Approval moves a draft to an approved state; it does not authorize posting. Mark content posted only after the user confirms publication or a separately authorized connector reports success. Preserve timestamps and provenance for every state transition.

Do not publish externally, open social applications, copy to the clipboard, or attach images without explicit approval. Finish with queue changes, remaining drafts, and the next suggested action.
