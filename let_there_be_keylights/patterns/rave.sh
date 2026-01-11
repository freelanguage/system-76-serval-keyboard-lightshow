#!/bin/bash
# Rave Mode - fast random color strobing
source "$(dirname "$0")/keylight_lib.sh"

COLORS=("FF0000" "00FF00" "0000FF" "FFFF00" "FF00FF" "00FFFF" "FFFFFF")
SPEED=${1:-0.08}

echo "🎉 Rave Mode (Ctrl+C to stop) - EPILEPSY WARNING!"
trap 'set_all "FFFFFF"; exit' INT

while true; do
    c1=${COLORS[$RANDOM % ${#COLORS[@]}]}
    c2=${COLORS[$RANDOM % ${#COLORS[@]}]}
    set_zones "$c1" "$c2" "$c1" "$c2"
    sleep $SPEED
done
