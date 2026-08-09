---
name: bounty-hunter
description: Execute a selected software bounty from verification through implementation and a review-ready pull request with explicit external-action checkpoints. Use when the user invokes $pro:bounty-hunter or asks to pursue a specific GitHub bounty end to end.
---

# Pro Bounty Hunter

Require an exact bounty URL. Verify GitHub authentication, repository access, bounty status/terms/reward, acceptance criteria, claim rules, contributor guidance, license, current competition, and local work in progress. Run current `$pro:bounty-recon` reasoning before any claim. Stop for unavailable, ambiguous, disallowed, economically irrational, or already-satisfied work.

## Claim checkpoint

Present target, reward, terms, competition state, effort range, risks, and the exact external claim/comment action. Obtain explicit approval before commenting, claiming, forking, or contacting maintainers. Never imply exclusivity that the platform does not guarantee.

After approval, create or reuse the user's fork without changing unrelated Git configuration, clone into a fresh explicit directory, establish the upstream remote, run the documented baseline, and create a dedicated branch. Preserve the target repository's instructions.

## Plan and implement

Create local planning artifacts with requirements, acceptance criteria, design, test strategy, and bail conditions. Obtain approval when the plan materially expands scope or changes public behavior. Implement the smallest maintainable solution with tests, documentation, and repository checks. Do not bypass failures, rewrite upstream history, expose secrets, or include unrelated changes.

Repeat recon immediately before submission. If competition or bounty state materially changed, stop with updated options.

## Submission checkpoint

Show the complete diff summary, commits, tests, limitations, competition update, and proposed PR body. Obtain explicit approval before pushing or opening the upstream PR unless the user already expressly authorized those exact actions. Create the PR against the verified base, link the bounty, follow its disclosure/template rules, then re-read it to confirm metadata.

Report URLs, branch, checks, risks, and follow-up. Do not merge, delete branches, mark payment received, or clean the working directory without separate verified lifecycle steps.
