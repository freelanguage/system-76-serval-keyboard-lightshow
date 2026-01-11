#!/bin/bash
# Aurora Borealis - flowing pastels
source "$(dirname "$0")/keylight_lib.sh"

AURORA=("00FF80" "00FFAA" "00FFDD" "00DDFF" "00AAFF" "0080FF" "4040FF" "8000FF" "AA00FF" "DD00FF" "FF00DD" "FF00AA")
SPEED=${1:-0.25}

echo "🌌 Aurora Mode (Ctrl+C to stop)"
trap 'set_all "FFFFFF"; exit' INT

while true; do
    for i in {0..11}; do
        set_zones "${AURORA[$i]}" "${AURORA[$(((i+3)%12))]}" "${AURORA[$(((i+6)%12))]}" "${AURORA[$(((i+9)%12))]}"
        sleep $SPEED
    done
done
