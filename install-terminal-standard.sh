#!/usr/bin/env bash
# install-terminal-standard.sh — Terminal.app standard, no Ghostty, no iTerm2.
# Validates the standard toolchain and imports the per-task .terminal profiles.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"

wanted=(git gh starship zoxide fzf direnv eza bat btm zellij)
missing=()
for t in "${wanted[@]}"; do
  command -v "$t" >/dev/null 2>&1 || missing+=("$t")
done
if [ "${#missing[@]}" -gt 0 ]; then
  echo "missing: ${missing[*]}"
  echo "install with: brew install ${missing[*]} (plus: brew install --cask font-jetbrains-mono-nerd-font)"
  exit 1
fi
echo "toolchain ok: ${wanted[*]}"

open "$REPO_DIR"/terminal-profiles/*.terminal
echo "imported task profiles — open one via Terminal.app Shell > New Window > profile name."
