#!/usr/bin/env bash
set -euo pipefail
yaml="${1:?yaml file required}"
ok=0
nginx -t >/dev/null 2>&1 && ok=1
awk -F': ' '/route:/{print $2}' "$yaml" | sort | while read -r route; do
  printf 'nginx_precheck_ok{route="%s"} %d\n' "$route" "$ok"
done