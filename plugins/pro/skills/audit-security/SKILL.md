---
name: audit-security
description: Perform a deep security audit covering dependency CVEs, OWASP risks, secrets and repository hygiene, infrastructure, and framework-specific vulnerabilities. Use when the user invokes $pro:audit-security or says audit.security.
---

# Pro Security Audit

Treat the audit as read-only unless the user selects findings for backlog capture. Never expose discovered secret values; redact them. Do not install missing scanners automatically.

## Detect and scan

Detect package managers, frameworks, containers, infrastructure, and CI. Run available native audits such as `npm audit`, `yarn audit`, `pnpm audit`, `pip-audit`, `cargo audit`, `bundle-audit`, `composer audit`, or `govulncheck`. Record unavailable tools and continue.

Analyze OWASP Top 10 risks using code context and data flow, not pattern matches alone: access control, cryptography, injection, insecure design, misconfiguration, vulnerable components, authentication, integrity/deserialization, logging, and SSRF. Add framework-specific checks for detected stacks, including auth middleware, CORS, rate limiting, CSRF, debug settings, server/client data exposure, unsafe HTML, and security headers.

Audit repository hygiene: tracked sensitive files, `.gitignore`, `.env` versus examples, inline CI secrets, and current-file secret patterns. Use an available history scanner such as gitleaks or trufflehog; otherwise record that historical scanning was skipped. Avoid printing tokens or credential material in commands or reports.

## Report

Give every finding a severity, evidence location, explanation, remediation, and stable fingerprint. Use `cve|package|version|id` for dependencies and file/line plus issue type for static findings. Score categories with:

`max(0, 100 - critical*30 - high*15 - medium*5 - low*2)`

Summarize overall risk without implying that a static audit proves security. Display the scorecard and save `security-audit-<timestamp>.md` in the system temp directory. List scans run, skipped, and failed separately.

Offer optional deduplicated backlog capture with category `security`, `source: "$pro:audit-security"`, and current branch. Opening the report requires explicit approval.
