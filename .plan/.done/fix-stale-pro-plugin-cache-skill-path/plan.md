# Prevent stale Pro plugin cache skill paths after updates

## Reproduction

1. Start a Codex thread while Pro version `A` is installed.
2. Change the plugin source, replace its cachebuster with version `B`, and reinstall it.
3. Continue invoking a Pro skill in the original thread.
4. Codex attempts to load a skill from the removed version `A` cache path and reports `No such file or directory (os error 2)`.

Expected: repository contributors have an explicit update workflow that validates the source, installs a fresh version, verifies the installed cache, and makes the new-thread boundary clear.

Actual: the repository has no setup or update documentation, Makefile, or local automation. Source edits are visible through a symlink but do not automatically refresh the installed cache, and an existing thread can retain the deleted cache path.

Environment: Codex CLI on macOS, personal marketplace `~/.agents/plugins/marketplace.json`, local source symlink `/Users/wilmooreiii/plugins/pro` to this repository.

Frequency: deterministic when an existing thread references an installed version that is replaced.

Severity: medium; affected skills fail to load in stale threads and the recovery/install path is undiscoverable.

## Hypotheses and evidence

- Confirmed: Codex loads the active Pro skills from `~/.codex/plugins/cache/personal/pro/<manifest-version>/skills`, not directly from the repository.
- Confirmed: the reported `0.1.0+codex.20260731163158` directory is absent; the installed and enabled version is `0.2.0+codex.20260807213750`.
- Confirmed: `/Users/wilmooreiii/plugins/pro` is a symlink to `plugins/pro` in this repository, and the personal marketplace exposes `pro@personal` from that source.
- Confirmed: the repository README is empty and contains no install/update command.
- Likely boundary: a running thread retains the skill root selected when the thread started; reinstalling cannot rewrite that thread's already-provided absolute path.

## Root cause

Codex installs the marketplace source into a manifest-versioned cache and supplies absolute paths
from that cache to a thread. Repository edits update the symlinked marketplace source but do not
update the installed cache. Reinstalling under a fresh cachebuster replaces the installed version,
while an already-running thread can retain its prior absolute cache path. Because this repository
had no documented or automated update lifecycle, contributors could edit the source or reinstall
mid-thread without knowing that a new cache version and new thread were both required.

## Planned fix

- Add repository-owned commands for validation, cachebuster update, reinstall, and installed-cache verification.
- Add regression checks for marketplace/source wiring and required lifecycle guidance.
- Document source discovery, cache behavior, update steps, stale-thread recovery, and why no direct home skill symlink is required.

## Regression tests

- A repository test verifies that the plugin source, marketplace entry, update command, and new-thread recovery guidance remain present and internally consistent.
- Plugin validation succeeds against `plugins/pro`.

## Verification

- `make test`: passed, including rejection of an incorrect local marketplace source.
- `make validate`: passed with Codex's plugin validator.
- `make doctor`: confirmed the repository source symlink, personal marketplace, manifest version,
  and installed cache.
- `make verify`: confirmed the installed plugin content exactly matches the source for the manifest
  version.
- `git diff --check`: passed.
- `coderabbit --prompt-only`: unavailable in the installed CLI; it directed use of
  `coderabbit review --agent`.
- `coderabbit review --agent --type uncommitted`: completed with two valid findings. Replaced a
  machine-specific README path and strengthened marketplace source-path validation with a negative
  regression fixture.
