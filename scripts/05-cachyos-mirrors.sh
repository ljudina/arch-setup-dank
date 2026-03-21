#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT_DIR/scripts/lib.sh"

is_cachyos || return 0

if command -v cachyos-rate-mirrors >/dev/null 2>&1; then
  log "Optimizing CachyOS mirrors"
  sudo cachyos-rate-mirrors
elif command -v rate-mirrors >/dev/null 2>&1; then
  log "Optimizing mirrors with rate-mirrors"
  sudo cp /etc/pacman.d/mirrorlist "/etc/pacman.d/mirrorlist.bak.$(date +%s)"
  rate-mirrors --allow-root --protocol https cachyos | sudo tee /etc/pacman.d/mirrorlist >/dev/null
fi

# Refresh database after mirror update
sudo pacman -Sy
