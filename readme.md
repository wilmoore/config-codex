# Pro and Author for Codex

This repository contains the source for the local `pro` and `author` Codex plugins. Codex does not load these
skills directly from the checkout. The local path and installed cache form this chain:

```text
this repository/plugins/<plugin>
  <- ~/plugins/<plugin> (symlink)
  <- personal marketplace plugin source
  -> ~/.codex/plugins/cache/personal/<plugin>/<manifest-version>/skills
  -> a newly started Codex thread
```

The personal marketplace is discovered automatically at
`~/.agents/plugins/marketplace.json`. Its entries point at `~/plugins/<plugin>`, which are symlinks
to this checkout. No skill-by-skill links into `~/.codex/skills` are needed.

## Requirements

- `codex` on `PATH`
- Python 3
- PyYAML for Python, or `uv` as the isolated validation fallback
- Codex's built-in `plugin-creator` skill at
  `~/.codex/skills/.system/plugin-creator`
- The personal marketplace entry and `~/plugins/pro` source link described above

Run `make doctor` to check the local wiring without changing anything.

## Validate changes

```sh
make check
```

This runs the repository regression test and Codex's plugin validator.

## Install an updated build

```sh
make install
```

The install target performs the complete local-development update loop:

1. replaces the manifest's Codex cachebuster with a fresh UTC timestamp;
2. validates the plugin;
3. reads the marketplace name from the personal marketplace file;
4. runs `codex plugin add pro@<marketplace>`;
5. verifies that the installed cache contains every source skill.

The cachebuster update intentionally modifies
`plugins/pro/.codex-plugin/plugin.json`. Commit that version change with the plugin changes.

After installation, start a new Codex thread. Threads retain the absolute skill paths they were
given when they started. If an old thread refers to a removed cache directory, Codex reports an
error such as:

```text
Failed to load skill pro:pr-merged at
~/.codex/plugins/cache/personal/pro/<old-version>/skills/pr-merged/SKILL.md:
No such file or directory (os error 2)
```

That message does not mean the skill is missing from the source or current installation. Confirm
with `make doctor`, then retry in a new thread. Do not recreate the obsolete cache directory.

## Useful commands

```sh
make help       # list repository tasks
make doctor     # inspect source, marketplace, and installed-cache wiring
make validate   # validate the plugin structure and every skill
make test       # run repository lifecycle regression checks
make check      # run test and validate
make install    # cachebust, validate, reinstall, and verify Pro
make install-author # cachebust, validate, reinstall, and verify Author
make verify     # verify the current installed cache against the source
```
