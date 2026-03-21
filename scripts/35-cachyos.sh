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

# Log kernel info for visibility
log "Kernel: $(uname -r)"
