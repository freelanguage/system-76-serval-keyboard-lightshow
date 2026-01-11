#!/bin/bash
# Breathing - gentle pulse effect
source "$(dirname "$0")/keylight_lib.sh"

COLOR=${1:-"00FFFF"}
SPEED=${2:-0.03}

echo "💨 Breathing mode - Color: #$COLOR (Ctrl+C to stop)"
trap 'set_brightness 255; exit' INT

set_all "$COLOR"
while true; do
    for b in $(seq 255 -5 30); do
        set_brightness $b
        sleep $SPEED
    done
    for b in $(seq 30 5 255); do
        set_brightness $b
        sleep $SPEED
    done
done
