#!/bin/sh
set -eu

skill=plugins/pro/skills/pr/SKILL.md
policy=plugins/pro/skills/pr/references/version-policy.md

test -f "$skill"
test -f "$policy"

grep -Fq 'apply its relevance-first automatic policy' "$skill"
grep -Fq 'apply that result automatically without asking the user' "$skill"
grep -Fq 'Do not create `version-bump.json` when the automatic result is no bump' "$skill"

for rule in \
  '| `feat/*` | minor |' \
  '| `fix/*` | patch |' \
  '| `perf/*` | patch |' \
  '| `docs/*` | none |' \
  '| `chore/*` | none |' \
  '| `ops/*` | none |' \
  '| `test/*` | none |' \
  '| `refactor/*` | none |' \
  '| `spike/*` | none |'
do
  grep -Fq "$rule" "$policy"
done

grep -Fq 'Opportunity records on `ops/*` with tooling `package.json` | no bump' "$policy"
grep -Fq 'Relevant `feat/*`, `0.1.0` unchanged | apply `0.2.0` automatically' "$policy"
grep -Fq 'Conflicting version sources or intent | ask one focused question' "$policy"

printf '%s\n' 'Pro PR automatic version policy checks passed'
