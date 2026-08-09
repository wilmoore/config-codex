---
name: bip-setup
description: Configure a repository's build-in-public voice, platforms, privacy boundaries, and capture threshold. Use when the user invokes $pro:bip-setup or asks to calibrate public development updates from examples or a preferred style.
---

# Pro Build in Public Setup

Inspect existing `.plan/build-in-public/config.json` and preserve unknown fields. Offer calibration from user-provided writing samples, explicitly supplied public URLs, or a concise preset interview. Browsing or importing URLs requires the user's source and uses only content they are authorized to provide.

Derive a short voice profile covering tone, sentence length, technical depth, humor, formatting, calls to action, phrases to favor or avoid, and platform differences. Ask for target platforms, capture threshold (`high`, `medium`, or `low`), topics never to disclose, embargo rules, and whether suggestions should be proactive or explicit-only.

Preview the resulting configuration and sample X/LinkedIn drafts before writing. Require confirmation, then create or update `.plan/build-in-public/config.json` atomically. Do not store full imported posts when a concise derived profile and source attribution suffice. Never store credentials, private analytics, customer data, or posting tokens.

Initialize empty queue/history files only when the user approves the workflow. Validate JSON and report paths, selected platforms, threshold, privacy exclusions, and how to use `$pro:bip` next. This setup never publishes content or configures external social credentials.
