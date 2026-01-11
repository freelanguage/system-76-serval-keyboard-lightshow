#!/bin/bash
# Matrix - green digital rain
source "$(dirname "$0")/keylight_lib.sh"

GREENS=("003300" "004400" "005500" "007700" "009900" "00BB00" "00DD00" "00FF00")
SPEED=${1:-0.12}

echo "💊 Matrix Mode (Ctrl+C to stop)"
trap 'set_all "FFFFFF"; exit' INT

while true; do
    for zone in "${ZONES[@]}"; do
        if ((RANDOM % 3 == 0)); then
            set_zone "$zone" "00FF00"
        else
            set_zone "$zone" "${GREENS[$RANDOM % ${#GREENS[@]}]}"
        fi
    done
    sleep $SPEED
done
