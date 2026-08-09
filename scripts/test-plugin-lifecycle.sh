#!/bin/sh
set -eu

test -f Makefile
test -x scripts/plugin-lifecycle.sh

for target in doctor validate test check install verify; do
  grep -Fq "${target}:" Makefile || {
    printf 'missing Makefile target: %s\n' "$target" >&2
    exit 1
  }
done

grep -Fq 'update_plugin_cachebuster.py' Makefile
grep -Fq 'plugin add' Makefile
grep -Fq 'start a new Codex thread' readme.md
grep -Fq 'No such file or directory (os error 2)' readme.md
grep -Fq 'make install' readme.md

backlog_resume_skill=plugins/pro/skills/backlog-resume/SKILL.md
grep -Fq 'Treat backlog reconciliation as a mandatory gate' "$backlog_resume_skill"
grep -Fq 'merged PR or equivalent default-branch implementation conclusively satisfies' "$backlog_resume_skill"
grep -Fq 'Automatically set a conclusively completed item to `resolved`' "$backlog_resume_skill"
grep -Fq 'conduct a focused interview before changing status or starting work' "$backlog_resume_skill"
grep -Fq 'Do not silently start or resume multiple independent items' "$backlog_resume_skill"

python3 -c '
import json
manifest = json.load(open("plugins/pro/.codex-plugin/plugin.json"))
assert manifest["name"] == "pro"
assert manifest["skills"] == "./skills/"
assert "+codex." in manifest["version"]
'

fixture_dir=$(mktemp -d)
trap 'rm -rf "$fixture_dir"' EXIT HUP INT TERM
printf '%s\n' \
  '{"name":"personal","plugins":[{"name":"pro","source":{"source":"local","path":"./plugins/not-pro"}}]}' \
  > "$fixture_dir/marketplace.json"
if MARKETPLACE_PATH="$fixture_dir/marketplace.json" ./scripts/plugin-lifecycle.sh doctor >/dev/null 2>&1; then
  printf '%s\n' 'doctor accepted an incorrect local marketplace source' >&2
  exit 1
fi

printf '%s\n' 'plugin lifecycle regression checks passed'
