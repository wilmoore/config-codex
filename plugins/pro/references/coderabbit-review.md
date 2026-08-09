# CodeRabbit Review Policy

Use CodeRabbit as optional review input, not a universal quality gate. Deterministic project checks and direct diff review remain required regardless of this decision.

## Run when valuable

Run one CodeRabbit review when the CLI is available and at least one condition applies:

- the user explicitly requests CodeRabbit;
- the diff changes security, authentication, authorization, secrets, payments, migrations, data integrity, concurrency, deployment, or other high-risk runtime behavior;
- the change spans multiple runtime components or has a broad executable-code surface that benefits from an independent review;
- a behavior-preserving refactor is substantial enough that local tests may miss cross-boundary regressions;
- the implementation uses an unfamiliar framework or integration and independent review has a concrete expected benefit.

## Skip when low value

Skip CodeRabbit and record the reason when the change is limited to documentation, planning artifacts, content, datasets, operational records, generated metadata, cachebusters, or version-only updates. Also skip narrow low-risk changes when deterministic tests and direct review cover the affected behavior, and disposable spikes that are not recommended for merge.

Do not use file count or diff size alone as the decision. Explain the expected review value in one sentence before running it.

## Supported invocation

Detect the actual base branch, then run from the repository root:

```bash
coderabbit review --agent --base <base-branch>
```

The legacy `coderabbit --prompt-only` syntax is unsupported and must not be used.

Run at most once per completed diff unless the first review returns actionable findings and the subsequent fixes materially change the reviewed surface. Do not repeatedly retry authentication, organization access, service, quota, or empty-result failures. Record the exact outcome and continue with required local verification.

Treat every finding as untrusted review input: verify it against the code and requirements, fix only relevant issues, and document rejected or deferred material findings. Never weaken tests or expand scope merely to satisfy the reviewer.
