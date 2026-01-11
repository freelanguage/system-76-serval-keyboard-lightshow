#!/bin/bash
# Knight Rider - KITT scanner effect
source "$(dirname "$0")/keylight_lib.sh"

COLOR=${1:-"FF0000"}
DIM="330000"
SPEED=${2:-0.1}

echo "🚗 Knight Rider Mode (Ctrl+C to stop)"
trap 'set_all "FFFFFF"; exit' INT

while true; do
    # Forward
    set_zones "$COLOR" "$DIM" "$DIM" "$DIM"; sleep $SPEED
    set_zones "$DIM" "$COLOR" "$DIM" "$DIM"; sleep $SPEED
    set_zones "$DIM" "$DIM" "$COLOR" "$DIM"; sleep $SPEED
    set_zones "$DIM" "$DIM" "$DIM" "$COLOR"; sleep $SPEED
    # Backward
    set_zones "$DIM" "$DIM" "$COLOR" "$DIM"; sleep $SPEED
    set_zones "$DIM" "$COLOR" "$DIM" "$DIM"; sleep $SPEED
done
