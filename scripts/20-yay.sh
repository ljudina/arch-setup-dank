#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT_DIR/scripts/lib.sh"

if command -v yay >/dev/null 2>&1; then
  log "yay already installed"
  exit 0
fi

log "Installing yay-bin"
tmpdir="$(mktemp -d)"
trap 'rm -rf "$tmpdir"' EXIT

git clone --depth=1 https://aur.archlinux.org/yay-bin.git "$tmpdir/yay-bin"
(
  cd "$tmpdir/yay-bin"
  makepkg -si --noconfirm
)

need_cmd yay
