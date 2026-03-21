#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT_DIR/scripts/lib.sh"

is_cachyos || return 0

log "Applying CachyOS optimizations"

# Process priority management
enable_service_now ananicy-cpp.service

# IRQ distribution across cores
enable_service_now irqbalance.service

# Optimize pacman mirrors
if command -v rate-mirrors >/dev/null 2>&1; then
  log "Optimizing mirror list with rate-mirrors"
  sudo cp /etc/pacman.d/mirrorlist "/etc/pacman.d/mirrorlist.bak.$(date +%s)"
  rate-mirrors --allow-root --protocol https cachyos | sudo tee /etc/pacman.d/mirrorlist >/dev/null
fi

# Log kernel info for visibility
log "Kernel: $(uname -r)"
