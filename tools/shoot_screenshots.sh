#!/usr/bin/env bash
#
# Copyright (c) 2026 Laurent Dinclaux <laurent@knc.nc>
# SPDX-License-Identifier: AGPL-3.0-or-later
#
# Capture every target platform into assets/screenshots/:
#   <platform>_{main,card}.png      the first phase card and the next one
#   <platform>_{detail,eclipse}.png the first and the last card of the deck
#                                   SELECT opens, on the platforms that have it
#
# To pin a specific Moon phase (e.g. for the store), set DBG_NOW to a fixed UTC
# epoch in src/c/moonphases.c and `pebble build` BEFORE running this, then set it
# back to 0 afterwards. emu-set-time is NOT used: the app reads the time once
# per hour, and the setting is wiped when the app relaunches.
#
# Single emulator at a time: `pebble kill` clears the running QEMU before the
# next platform. Requires the toLocaleDateString-free pkjs (otherwise pypkjs
# OOM-crashes and every command spawns a fresh emulator).
#
# Usage:  tools/shoot_screenshots.sh [phases|details|all]   (default: all)
#
set -u
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
OUT="$ROOT/assets/screenshots"
mkdir -p "$OUT"

PLATFORMS="aplite basalt chalk diorite emery flint gabbro"
# Aplite has no deck on SELECT.
DETAIL_PLATFORMS="basalt chalk diorite emery flint gabbro"
# Presses of DOWN from the first card of the deck to its last, the next eclipse.
DETAIL_LAST=5
MODE="${1:-all}"

shoot() {  # platform, name
  pebble screenshot --emulator "$1" --no-open "$OUT/${1}_$2.png" 2>&1 | tail -1
}

press() {  # platform, button
  pebble emu-button click "$2" --emulator "$1" 2>&1 | tail -1
  timeout 2 tail -f /dev/null                        # the next card slides in
}

for P in $PLATFORMS; do
  case "$MODE" in
    phases) DETAILS=0 ;;
    *) case " $DETAIL_PLATFORMS " in *" $P "*) DETAILS=1 ;; *) DETAILS=0 ;; esac ;;
  esac
  [ "$MODE" = details ] && [ "$DETAILS" = 0 ] && continue
  echo "===== $P ====="
  pebble install --emulator "$P" 2>&1 | tail -1
  timeout 6 tail -f /dev/null                       # app launch + intro animation
  if [ "$MODE" != details ]; then
    shoot "$P" main
    press "$P" down
    shoot "$P" card
    press "$P" up
  fi
  if [ "$DETAILS" = 1 ]; then
    press "$P" select
    shoot "$P" detail
    for _ in $(seq "$DETAIL_LAST"); do press "$P" down; done
    shoot "$P" eclipse
  fi
  pebble kill 2>&1 | tail -1                         # tidy: one emulator at a time
done
echo "Done -> $OUT"
