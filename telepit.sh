#!/usr/bin/env bash
set -euo pipefail
MAPPA="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"
FW=${FW:-$HOME/Momentum-Firmware}
CEL=/ext/badusb/botirocky
PORT=$(ls /dev/serial/by-id/usb-Flipper_Devices_Inc.* 2>/dev/null | head -1 || true)
[ -n "$PORT" ] || { echo "Nincs USB-n Flipper. Kézzel: másold a badusb/*.txt fájlokat az SD-kártya $CEL mappájába." >&2; exit 1; }
[ -d "$FW/scripts" ] || { echo "Nincs meg a firmware-mappa a storage.py-hoz: $FW (FW=... változóval állítható)" >&2; exit 1; }
cd "$FW"
fut() { uv run -q --with pyserial --with colorlog python3 scripts/storage.py -p "$PORT" "$@"; }
fut mkdir "$CEL" >/dev/null 2>&1 || true
for f in "$MAPPA"/badusb/*.txt; do
    fut send "$f" "$CEL/$(basename "$f")" >/dev/null && echo "feltöltve: $CEL/$(basename "$f")"
done
