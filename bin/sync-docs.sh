#!/usr/bin/env bash
# ufw-rule-export (william-k-james): Work in progress — mostly for my own workflow.
set -euo pipefail
rsync -avh --delete "${1:?src}" "${2:?dst}"
