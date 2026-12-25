#!/usr/bin/env sh
set -eu
cfg="${1:?missing toml}"
awk -F'"' '/^port/ {print $2}' "$cfg" | LC_ALL=C sort -u | while IFS= read -r port; do
  ufw status | awk -v p="$port" '$1 == p {print $1, $2, $3}'
done | LC_ALL=C sort