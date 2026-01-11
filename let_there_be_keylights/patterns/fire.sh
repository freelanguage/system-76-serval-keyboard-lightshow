#!/bin/bash
# Fire Effect - flickering flames
source "$(dirname "$0")/keylight_lib.sh"

FIRE_COLORS=("FF0000" "FF2000" "FF4000" "FF6000" "FF8000" "FFA000" "FFC000" "FF4500")

echo "🔥 Fire Mode (Ctrl+C to stop)"
trap 'set_all "FFFFFF"; exit' INT

while true; do
    for zone in "${ZONES[@]}"; do
        color=${FIRE_COLORS[$RANDOM % ${#FIRE_COLORS[@]}]}
        set_zone "$zone" "$color"
    done
    sleep 0.$(printf '%02d' $((RANDOM % 15 + 5)))
done
