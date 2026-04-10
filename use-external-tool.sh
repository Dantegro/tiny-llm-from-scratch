#!/usr/bin/env bash
set -euo pipefail

# Small wrapper script for running project tools from the local virtual environment.

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
venv_dir="$script_dir/.venv"

if [[ ! -x "$venv_dir/bin/python" ]]; then
  echo "Could not find a local virtual environment in .venv." >&2
  exit 1
fi

if [[ -f "$venv_dir/bin/activate" ]]; then
  # shellcheck source=/dev/null
  source "$venv_dir/bin/activate"
else
  echo "Missing activate script in .venv." >&2
  exit 1
fi

if [[ $# -eq 0 ]]; then
  exec "${SHELL:-/bin/bash}"
fi

exec "$@"
