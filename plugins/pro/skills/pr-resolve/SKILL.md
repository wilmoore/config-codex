---
name: pr-resolve
description: Resolve all actionable review threads on the current pull request, verify each change, reply with evidence, and confirm no unresolved threads remain. Use when the user invokes $pro:pr-resolve, says pr.resolve, or asks to address PR review feedback.
---

# Pro PR Resolve

Identify the pull request for the current branch with `gh`. Read PR metadata, checks, changed files, and every review thread, including resolved state and comments. Use GitHub GraphQL when the normal PR view does not expose thread state.

Create a checklist containing every unresolved thread. For each thread:

1. Understand the request in repository context.
2. Implement it if valid and in scope.
3. If it is incorrect, obsolete, conflicting, or unsafe, do not blindly comply; document the evidence and ask the user when the choice materially changes behavior or scope.
4. Run focused verification, then broader relevant checks.
5. Commit coherent changes when the workflow calls for commits.
6. Reply with what changed and the verification or commit reference.
7. Resolve the thread only after the concern is actually addressed.

Do not skip bot threads without inspection. Do not mark a thread resolved merely because a reply was posted. At the end, query thread state again and report unresolved count, checks, commits, and any blocked discussions. Definition of done is zero actionable unresolved threads and passing relevant checks, unless the user explicitly accepts a documented exception.
