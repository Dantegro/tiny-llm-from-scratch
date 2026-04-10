#!/usr/bin/env bash
set -euo pipefail

# Small wrapper script for running project tools from the local virtual environment.
#
# I am currently working on this project using loaned university laptops.
# On those machines, installing apps / depencies normally can be awkward because some
# actions need admin credentials, especially when apps or tools want to go into
# protected system locations.
#
# Because of that, this project is set up to use a local virtual environment
# instead, so Python and related tools can run from the project without needing
# a full system-wide install.

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
preferred_venvs=("$script_dir/.venv-1" "$script_dir/.venv")

local_bin=""
for venv in "${preferred_venvs[@]}"; do
  if [[ -x "$venv/bin/python" ]]; then
    local_bin="$venv/bin"
    break
  fi
done

if [[ -z "$local_bin" ]]; then
  echo "Could not find a local virtual environment in .venv-1 or .venv." >&2
  exit 1
fi

export PATH="$local_bin:$PATH"

if [[ $# -eq 0 ]]; then
  exec "${SHELL:-/bin/bash}"
fi

exec "$@"
