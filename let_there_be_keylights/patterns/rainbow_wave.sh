#!/bin/bash
# Rainbow Wave - flowing colors across keyboard zones
source "$(dirname "$0")/keylight_lib.sh"

RAINBOW=("FF0000" "FF8000" "FFFF00" "00FF00" "00FFFF" "0000FF" "8000FF" "FF00FF")
SPEED=${1:-0.15}

echo "🌈 Rainbow Wave (Ctrl+C to stop, speed: ${SPEED}s)"
trap 'set_all "FFFFFF"; exit' INT

while true; do
    for i in {0..7}; do
        set_zones "${RAINBOW[$i]}" "${RAINBOW[$(((i+1)%8))]}" "${RAINBOW[$(((i+2)%8))]}" "${RAINBOW[$(((i+3)%8))]}"
        sleep $SPEED
    done
done
