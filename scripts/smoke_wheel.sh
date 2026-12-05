#!/usr/bin/env bash
# Install a built wheel into a fresh virtualenv and run the CLI on this repo's
# Markdown. Catches a wheel that is missing modules the source tree has (the
# PyPI 1.0.0 wheel lacked mdtoken/commands and crashed on every run).
# Usage: scripts/smoke_wheel.sh dist/mdtoken-*.whl
set -euo pipefail
wheel="$1"
venv="$(mktemp -d)"
trap 'rm -rf "$venv"' EXIT
python3 -m venv "$venv"
"$venv/bin/pip" install -q "$wheel"
"$venv/bin/mdtoken" --version
"$venv/bin/mdtoken" check --dry-run README.md
