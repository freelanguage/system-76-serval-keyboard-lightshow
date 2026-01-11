#!/bin/bash
# Police Lights - red/blue alternating flash
source "$(dirname "$0")/keylight_lib.sh"

SPEED=${1:-0.1}

echo "🚨 Police Mode (Ctrl+C to stop)"
trap 'set_all "FFFFFF"; exit' INT

while true; do
    set_zones "FF0000" "0000FF" "FF0000" "0000FF"
    sleep $SPEED
    set_zones "0000FF" "FF0000" "0000FF" "FF0000"
    sleep $SPEED
    set_all "FFFFFF"
    sleep 0.05
    set_all "000000"
    sleep 0.05
done
