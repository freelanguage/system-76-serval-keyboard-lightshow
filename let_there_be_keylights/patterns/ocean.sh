#!/bin/bash
# Ocean Waves - flowing blues
source "$(dirname "$0")/keylight_lib.sh"

OCEAN=("000080" "0000A0" "0000FF" "0040FF" "0080FF" "00A0FF" "00FFFF" "00C0C0")
SPEED=${1:-0.2}

echo "🌊 Ocean Mode (Ctrl+C to stop)"
trap 'set_all "FFFFFF"; exit' INT

while true; do
    for i in {0..7}; do
        set_zones "${OCEAN[$i]}" "${OCEAN[$(((i+2)%8))]}" "${OCEAN[$(((i+4)%8))]}" "${OCEAN[$(((i+6)%8))]}"
        sleep $SPEED
    done
done
