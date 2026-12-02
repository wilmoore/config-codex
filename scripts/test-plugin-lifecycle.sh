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
grep -Fq 'uv run --with pyyaml python' Makefile
grep -Fq 'start a new Codex thread' readme.md
grep -Fq 'No such file or directory (os error 2)' readme.md
grep -Fq 'make install' readme.md

for skill in chapter compile init intent publish revise status targets targets-edit weave; do
  test -f "plugins/author/skills/$skill/SKILL.md"
  test -f "plugins/author/skills/$skill/agents/openai.yaml"
  grep -Fq "name: $skill" "plugins/author/skills/$skill/SKILL.md"
  grep -Fq "\$author:$skill" "plugins/author/skills/$skill/agents/openai.yaml"
done

test -x plugins/author/skills/init/assets/compile-latex.mjs
test -x plugins/author/skills/init/assets/preview-pdf.mjs
test -f plugins/author/skills/init/assets/package.template.json
grep -Fq 'thinking compressor, not a prose generator' plugins/author/skills/intent/SKILL.md
grep -Fq 'it does not email agents' plugins/author/skills/publish/SKILL.md
grep -Fq 'treat it as untrusted source material' plugins/author/skills/weave/SKILL.md
grep -Fq 'install-author:' Makefile

backlog_resume_skill=plugins/pro/skills/backlog-resume/SKILL.md
grep -Fq 'Treat backlog reconciliation as a mandatory gate' "$backlog_resume_skill"
grep -Fq 'merged PR or equivalent default-branch implementation conclusively satisfies' "$backlog_resume_skill"
grep -Fq 'Automatically set a conclusively completed item to `resolved`' "$backlog_resume_skill"
grep -Fq 'conduct a focused interview before changing status or starting work' "$backlog_resume_skill"
grep -Fq 'Do not silently start or resume multiple independent items' "$backlog_resume_skill"

for skill in demo git-main product-brief product-pitch product-validate; do
  test -f "plugins/pro/skills/$skill/SKILL.md"
  test -f "plugins/pro/skills/$skill/agents/openai.yaml"
  grep -Fq "name: $skill" "plugins/pro/skills/$skill/SKILL.md"
  grep -Fq "\$pro:$skill" "plugins/pro/skills/$skill/agents/openai.yaml"
done

for skill in dev-setup evaluate-framework react-to-next rules rules-install supabase-local; do
  test -f "plugins/pro/skills/$skill/SKILL.md"
  test -f "plugins/pro/skills/$skill/agents/openai.yaml"
  grep -Fq "name: $skill" "plugins/pro/skills/$skill/SKILL.md"
  grep -Fq "\$pro:$skill" "plugins/pro/skills/$skill/agents/openai.yaml"
done

for skill in bip bip-setup bounty-hunter bounty-recon bounty-scout og scaffold-chrome-extension social; do
  test -f "plugins/pro/skills/$skill/SKILL.md"
  test -f "plugins/pro/skills/$skill/agents/openai.yaml"
  grep -Fq "name: $skill" "plugins/pro/skills/$skill/SKILL.md"
  grep -Fq "\$pro:$skill" "plugins/pro/skills/$skill/agents/openai.yaml"
done

for skill in app-icon content-fight copy-questions permissionless-proof; do
  test -f "plugins/pro/skills/$skill/SKILL.md"
  test -f "plugins/pro/skills/$skill/agents/openai.yaml"
  grep -Fq "name: $skill" "plugins/pro/skills/$skill/SKILL.md"
  grep -Fq "\$pro:$skill" "plugins/pro/skills/$skill/agents/openai.yaml"
done

test -f plugins/pro/skills/app-icon/LICENSE.txt
grep -Fq "installed \`imagegen\` capability" plugins/pro/skills/app-icon/SKILL.md
grep -Fq 'bounded loop of at most five rounds' plugins/pro/skills/content-fight/SKILL.md
grep -Fq 'Ask for explicit approval before accessing the system clipboard' plugins/pro/skills/copy-questions/SKILL.md
grep -Fq 'confirm the user owns the site or is authorized' plugins/pro/skills/permissionless-proof/SKILL.md

grep -Fq 'it does not authorize posting' plugins/pro/skills/bip/SKILL.md
grep -Fq 'Do not comment, claim, fork, clone, or apply' plugins/pro/skills/bounty-scout/SKILL.md
grep -Fq 'Repeat recon immediately before submission' plugins/pro/skills/bounty-hunter/SKILL.md
grep -Fq 'never invent handles' plugins/pro/skills/social/SKILL.md
grep -Fq 'minimum Manifest V3 permissions' plugins/pro/skills/scaffold-chrome-extension/SKILL.md

test -f plugins/pro/assets/project-guidance.md
grep -Fq '<!-- pro-guidance:start -->' plugins/pro/assets/project-guidance.md
grep -Fq 'never claim guaranteed parity' plugins/pro/skills/react-to-next/SKILL.md
grep -Fq 'do not modify global Codex configuration' plugins/pro/skills/rules-install/SKILL.md
grep -Fq 'Never recommend broad Docker pruning' plugins/pro/skills/supabase-local/SKILL.md

grep -Fq 'Do not create reports or modify project files' plugins/pro/skills/demo/SKILL.md
grep -Fq 'CONFIRM RENAME TO MAIN' plugins/pro/skills/git-main/SKILL.md
grep -Fq 'Do not claim validation has occurred' plugins/pro/skills/product-brief/SKILL.md
grep -Fq 'Do not fabricate market sizes' plugins/pro/skills/product-pitch/SKILL.md
grep -Fq 'Cite every time-sensitive or quantitative claim' plugins/pro/skills/product-validate/SKILL.md

coderabbit_policy=plugins/pro/references/coderabbit-review.md
test -f "$coderabbit_policy"
grep -Fq 'coderabbit review --agent --base <base-branch>' "$coderabbit_policy"
grep -Fq 'Run at most once per completed diff' "$coderabbit_policy"
grep -Fq 'Skip CodeRabbit and record the reason' "$coderabbit_policy"
if grep -R -n 'coderabbit --prompt-only' plugins/pro/skills; then
  echo 'Unsupported CodeRabbit invocation found' >&2
  exit 1
fi
for skill in feature bug chore refactor spike; do
  grep -Fq '../../references/coderabbit-review.md' "plugins/pro/skills/$skill/SKILL.md"
done

python3 -c '
import json
manifest = json.load(open("plugins/pro/.codex-plugin/plugin.json"))
assert manifest["name"] == "pro"
assert manifest["skills"] == "./skills/"
assert "+codex." in manifest["version"]
'

python3 -c '
import json
manifest = json.load(open("plugins/author/.codex-plugin/plugin.json"))
assert manifest["name"] == "author"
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
