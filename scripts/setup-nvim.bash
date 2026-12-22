#!/usr/bin/env bash
set -x
# shellcheck source=./scripts/common.bash
source "$(dirname "$0")/common.bash"

echo "Installing/updating nvim plugins (vim.pack)..."
nvim --headless \
  -c "lua vim.pack.update(nil, { force = true })" \
  -c "qa"
