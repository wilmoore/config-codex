#!/bin/sh
set -eu

plugin_name=${PLUGIN_NAME:-pro}
plugin_path=./plugins/$plugin_name
marketplace_path=${MARKETPLACE_PATH:-"$HOME/.agents/plugins/marketplace.json"}
source_path=${PLUGIN_SOURCE_PATH:-"$HOME/plugins/$plugin_name"}
cache_root=${PLUGIN_CACHE_ROOT:-"$HOME/.codex/plugins/cache/personal/$plugin_name"}

fail() {
  printf 'error: %s\n' "$*" >&2
  exit 1
}

manifest_version() {
  python3 -c 'import json,sys; print(json.load(open(sys.argv[1]))["version"])' \
    "$plugin_path/.codex-plugin/plugin.json"
}

check_source() {
  test -f "$marketplace_path" || fail "missing personal marketplace: $marketplace_path"
  test -e "$source_path" || fail "missing plugin source link/path: $source_path"

  expected=$(cd "$plugin_path" && pwd -P)
  actual=$(cd "$source_path" && pwd -P)
  test "$actual" = "$expected" || fail "$source_path resolves to $actual, expected $expected"

  python3 -c '
import json, sys
marketplace, name, expected_source = sys.argv[1:]
data = json.load(open(marketplace))
matches = [p for p in data.get("plugins", []) if p.get("name") == name]
if len(matches) != 1:
    raise SystemExit(f"personal marketplace must contain exactly one {name!r} plugin")
source = matches[0].get("source", {})
if source.get("source") != "local" or source.get("path") != expected_source:
    raise SystemExit(
        f"personal marketplace {name!r} source must be local path {expected_source!r}"
    )
' "$marketplace_path" "$plugin_name" "./plugins/$plugin_name"
}

verify_cache() {
  version=$(manifest_version)
  installed="$cache_root/$version"
  test -d "$installed" || fail "installed cache is missing for $version: $installed"

  for source_skill in "$plugin_path"/skills/*/SKILL.md; do
    skill=$(basename "$(dirname "$source_skill")")
    test -f "$installed/skills/$skill/SKILL.md" || fail "installed cache is missing skill: $skill"
  done

  diff -qr "$plugin_path" "$installed" >/dev/null || \
    fail "installed cache content differs from the source; run make install"
}

case ${1:-} in
  doctor)
    check_source
    version=$(manifest_version)
    printf 'source: %s\n' "$(cd "$source_path" && pwd -P)"
    printf 'marketplace: %s\n' "$marketplace_path"
    printf 'manifest version: %s\n' "$version"
    if test -d "$cache_root/$version"; then
      printf 'installed cache: %s\n' "$cache_root/$version"
    else
      printf 'installed cache: missing for %s (run make install)\n' "$version"
    fi
    ;;
  verify)
    check_source
    verify_cache
    printf 'installed cache matches plugin source for %s\n' "$(manifest_version)"
    ;;
  *)
    fail "usage: $0 {doctor|verify}"
    ;;
esac
