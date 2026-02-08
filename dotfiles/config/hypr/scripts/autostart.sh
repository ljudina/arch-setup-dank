#!/usr/bin/env bash
set -euo pipefail

# USB automounting (DMS does not handle this)
udiskie --automount --file-manager nautilus &
