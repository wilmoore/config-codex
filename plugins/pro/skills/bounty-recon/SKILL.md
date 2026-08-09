---
name: bounty-recon
description: Analyze active competing attempts and pull requests for a specific development bounty, returning CLEAR, CAUTION, LEAPFROG, or ABORT. Use when the user invokes $pro:bounty-recon or needs current competitive intelligence before claiming or submitting bounty work.
---

# Pro Bounty Recon

Resolve the exact bounty issue and canonical repository. Verify current issue state, bounty terms, claim mechanism, and timestamp before analyzing competition. Use primary GitHub and bounty-platform evidence; distinguish inaccessible data from no competition.

Discover attempts through linked pull requests, issue comments, timeline events, bounty-bot records, branches when visible, and repository search. For every plausible competitor, inspect recency, author activity, draft/merge state, review feedback, checks, diff scope, acceptance-criteria coverage, and unresolved gaps. Do not label abandoned work from age alone.

Classify:

- `CLEAR`: no credible active attempt and the bounty remains available;
- `CAUTION`: competition or terms are uncertain but a rational path remains;
- `LEAPFROG`: an active attempt exists with specific addressable gaps and differentiated work is permitted;
- `ABORT`: bounty unavailable, credible near-complete competition, disallowed duplicate work, or economics no longer justify pursuit.

Report evidence links, confidence, competitor table, threat analysis, gaps, recommendation, and recheck time. Save local recon state only when part of an authorized bounty workflow. Never comment, contact maintainers, claim work, or modify a competitor's branch.
