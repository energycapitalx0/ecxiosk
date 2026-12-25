#!/bin/sh
# S7c — CORE OE bind from ecxiosk substrate repo (kiosk tools plane)
set -eu
ECXIOSX_PREFIX="${ECXIOSX_PREFIX:-/opt/ecxiosx}"
LOG_DIR="${ECXIOSX_LOG:-/var/lib/ecxiosx/log}"
mkdir -p "$LOG_DIR" "$ECXIOSX_PREFIX/core" "$ECXIOSX_PREFIX/var-run" "$ECXIOSX_PREFIX/kiosk" 2>/dev/null || true
TS=$(date -u +%Y-%m-%dT%H:%M:%SZ)
echo "$TS STAGE S7c BEGIN ecxiosk-repo-core-oe" | tee -a "$LOG_DIR/boot.log"
for s in traefik authentik-lqhe globexdata-appstack perplexica-xlet; do
  echo "$TS STAGE S7c CORE_STACK=$s substrate=ecxiosk" | tee -a "$LOG_DIR/boot.log"
done
printf '%s
' '{"core_oe_required":true,"substrate":"energycapitalx0/ecxiosk","stacks":["traefik","authentik-lqhe","globexdata-appstack","perplexica-xlet"]}'   > "$ECXIOSX_PREFIX/var-run/core-oe-ecxiosk-repo.json" 2>/dev/null || true
REG_SRC="$(dirname "$0")/../core/CORE-OE-STACKS.json"
if [ -f "$REG_SRC" ]; then
  cp -a "$REG_SRC" "$ECXIOSX_PREFIX/core/CORE-OE-STACKS-ECXIOSK.json" 2>/dev/null || true
  cp -a "$REG_SRC" "$ECXIOSX_PREFIX/kiosk/CORE-OE-STACKS.json" 2>/dev/null || true
fi
echo "$TS STAGE S7c OK" | tee -a "$LOG_DIR/boot.log"
