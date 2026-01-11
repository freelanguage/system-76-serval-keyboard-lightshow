#!/bin/bash
# System76 Keyboard Lighting Library

KBD_PATH="/sys/class/leds/system76::kbd_backlight"
ZONES=("color_left" "color_center" "color_right" "color_extra")

set_zone() {
    local zone=$1
    local color=$2
    echo "$color" > "$KBD_PATH/$zone" 2>/dev/null
}

set_all() {
    local color=$1
    for zone in "${ZONES[@]}"; do
        set_zone "$zone" "$color"
    done
}

set_zones() {
    set_zone "color_left" "$1"
    set_zone "color_center" "$2"
    set_zone "color_right" "$3"
    set_zone "color_extra" "$4"
}

set_brightness() {
    echo "$1" > "$KBD_PATH/brightness" 2>/dev/null
}

# Color definitions
RED="FF0000"
GREEN="00FF00"
BLUE="0000FF"
CYAN="00FFFF"
MAGENTA="FF00FF"
YELLOW="FFFF00"
ORANGE="FF8000"
PINK="FF0080"
PURPLE="8000FF"
WHITE="FFFFFF"
OFF="000000"
