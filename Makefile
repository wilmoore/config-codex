SHELL := /bin/sh

PLUGIN_NAME ?= pro
PLUGIN_PATH := plugins/$(PLUGIN_NAME)
PLUGIN_CREATOR ?= $(HOME)/.codex/skills/.system/plugin-creator
MARKETPLACE_PATH ?= $(HOME)/.agents/plugins/marketplace.json
CODEX ?= codex
PYTHON ?= python3

.PHONY: help doctor validate test check install install-author verify

help:
	@sed -n 's/^## //p' Makefile

## make doctor    Check the local source, marketplace, and installed-plugin wiring.
doctor:
	@./scripts/plugin-lifecycle.sh doctor

## make validate  Validate the Pro plugin structure and skills.
validate:
	@if $(PYTHON) -c 'import yaml' >/dev/null 2>&1; then \
		validator='$(PYTHON)'; \
	elif command -v uv >/dev/null 2>&1; then \
		validator='uv run --with pyyaml python'; \
	else \
		printf '%s\n' 'Plugin validation requires PyYAML or uv.' >&2; \
		exit 1; \
	fi; \
	for plugin in plugins/*; do \
		$$validator "$(PLUGIN_CREATOR)/scripts/validate_plugin.py" "$$plugin"; \
	done

## make test      Run repository lifecycle regression checks.
test:
	@./scripts/test-plugin-lifecycle.sh
	@./scripts/test-pr-version-policy.sh

## make check     Run regression checks and plugin validation.
check: test validate

## make install   Cachebust, validate, reinstall, and verify Pro.
install:
	@$(PYTHON) "$(PLUGIN_CREATOR)/scripts/update_plugin_cachebuster.py" "$(PLUGIN_PATH)"
	@$(MAKE) validate
	@marketplace="$$( $(PYTHON) "$(PLUGIN_CREATOR)/scripts/read_marketplace_name.py" --marketplace-path "$(MARKETPLACE_PATH)" )"; \
		$(CODEX) plugin add "$(PLUGIN_NAME)@$$marketplace"
	@$(MAKE) verify
	@printf '%s\n' 'Installed successfully. Start a new Codex thread to load this version.'

## make install-author  Cachebust, validate, install, and verify Author.
install-author:
	@$(MAKE) install PLUGIN_NAME=author

## make verify    Verify the installed Pro cache matches the source skills.
verify:
	@./scripts/plugin-lifecycle.sh verify
