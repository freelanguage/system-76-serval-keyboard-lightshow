#!/bin/bash
# Set solid color across all zones
source "$(dirname "$0")/keylight_lib.sh"

COLOR=${1:-"FFFFFF"}
set_all "$COLOR"
echo "Set all zones to #$COLOR"
