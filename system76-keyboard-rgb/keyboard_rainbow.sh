#!/bin/bash
#
# System76 Serval WS Keyboard Rainbow Script
# Simple bash version for Arch Linux (omarchy)
#
# Usage: sudo ./keyboard_rainbow.sh [mode]
# Modes: rainbow, dance, wave, solid [hex_color]

# Auto-detect LED path
LED_BASE=""
for path in "/sys/class/leds/system76::kbd_backlight" \
            "/sys/class/leds/system76_acpi::kbd_backlight" \
            "/sys/class/leds/kbd_backlight"; do
    if [ -d "$path" ]; then
        LED_BASE="$path"
        break
    fi
done

if [ -z "$LED_BASE" ]; then
    echo "❌ No System76 keyboard LED path found!"
    echo "Install drivers: yay -S system76-dkms system76-acpi-dkms"
    exit 1
fi

echo "✅ Using LED path: $LED_BASE"

# Find color files
COLOR_FILES=()
for zone in color color_left color_center color_right color_extra; do
    if [ -f "$LED_BASE/$zone" ]; then
        COLOR_FILES+=("$LED_BASE/$zone")
        echo "  Found: $zone"
    fi
done

BRIGHTNESS="$LED_BASE/brightness"

# Function: set all zones to one color
set_color() {
    local color="$1"
    for f in "${COLOR_FILES[@]}"; do
        echo "$color" > "$f" 2>/dev/null
    done
}

# Function: set brightness
set_brightness() {
    echo "$1" > "$BRIGHTNESS" 2>/dev/null
}

# Function: HSV to RGB hex
hsv_to_hex() {
    local h=$1 s=$2 v=$3
    python3 -c "
import colorsys
r,g,b = colorsys.hsv_to_rgb($h, $s, $v)
print(f'{int(r*255):02X}{int(g*255):02X}{int(b*255):02X}')
"
}

# Set max brightness
set_brightness 255

# Trap Ctrl+C to reset
cleanup() {
    echo -e "\n🛑 Stopping... resetting to white"
    set_color "FFFFFF"
    set_brightness 128
    exit 0
}
trap cleanup SIGINT SIGTERM

MODE="${1:-rainbow}"
echo "▶️  Mode: $MODE (Ctrl+C to stop)"

case "$MODE" in
    rainbow)
        echo "🌈 Rainbow mode"
        hue=0
        while true; do
            color=$(hsv_to_hex "$hue" 1.0 1.0)
            set_color "$color"
            hue=$(python3 -c "print(round(($hue + 0.01) % 1.0, 3))")
            sleep 0.05
        done
        ;;
    
    dance)
        echo "💃 Dance mode"
        while true; do
            hue=$(python3 -c "import random; print(random.random())")
            color=$(hsv_to_hex "$hue" 1.0 1.0)
            set_color "$color"
            sleep 0.1
        done
        ;;
    
    wave)
        echo "🌊 Wave mode"
        hue=0
        while true; do
            i=0
            for f in "${COLOR_FILES[@]}"; do
                zone_hue=$(python3 -c "print(($hue + $i * 0.25) % 1.0)")
                color=$(hsv_to_hex "$zone_hue" 1.0 1.0)
                echo "$color" > "$f" 2>/dev/null
                ((i++))
            done
            hue=$(python3 -c "print(round(($hue + 0.01) % 1.0, 3))")
            sleep 0.03
        done
        ;;
    
    solid)
        COLOR="${2:-FFFFFF}"
        echo "🎨 Solid color: #$COLOR"
        set_color "$COLOR"
        ;;
    
    *)
        echo "Unknown mode: $MODE"
        echo "Usage: $0 [rainbow|dance|wave|solid HEX_COLOR]"
        ;;
esac
