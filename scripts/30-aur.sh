#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT_DIR/scripts/lib.sh"

get_aur_helper >/dev/null
aur_install_file "$ROOT_DIR/config/aur.txt"
