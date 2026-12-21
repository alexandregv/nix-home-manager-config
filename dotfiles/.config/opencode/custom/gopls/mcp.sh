#!/usr/bin/env bash
set -euo pipefail

project_dir="${PWD}"

if [ -f "$project_dir/flake.nix" ]; then
  exec nix develop "$project_dir" --command gopls mcp
fi

exec nix run nixpkgs#gopls -- mcp
