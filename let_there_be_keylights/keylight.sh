#!/bin/bash
# 🎹 System76 Keyboard Light Controller
# Master launcher for all lighting patterns

SCRIPT_DIR="$(dirname "$0")/patterns"

show_menu() {
    clear
    echo "╔═══════════════════════════════════════════════════════╗"
    echo "║     🎹 LET THERE BE KEYLIGHTS! 🎹                     ║"
    echo "║     System76 Keyboard Lighting Controller             ║"
    echo "╠═══════════════════════════════════════════════════════╣"
    echo "║  ANIMATED PATTERNS                                    ║"
    echo "║    1) 🌈 Rainbow Wave   - Flowing spectrum            ║"
    echo "║    2) 💨 Breathing      - Gentle pulse                ║"
    echo "║    3) 🚨 Police         - Red/Blue flash              ║"
    echo "║    4) 🔥 Fire           - Flickering flames           ║"
    echo "║    5) 🌊 Ocean          - Calming blues               ║"
    echo "║    6) 🎉 Rave           - Fast strobing               ║"
    echo "║    7) 💊 Matrix         - Green digital rain          ║"
    echo "║    8) 🚗 Knight Rider   - KITT scanner                ║"
    echo "║    9) 🌌 Aurora         - Northern lights             ║"
    echo "╠═══════════════════════════════════════════════════════╣"
    echo "║  STATIC COLORS                                        ║"
    echo "║    r) ❤️  Red       g) 💚 Green      b) 💙 Blue       ║"
    echo "║    y) 💛 Yellow     p) 💜 Purple     c) 🩵 Cyan       ║"
    echo "║    w) 🤍 White      o) 🧡 Orange     m) 💗 Magenta    ║"
    echo "║    x) ⬛ Off                                          ║"
    echo "╠═══════════════════════════════════════════════════════╣"
    echo "║    s) Set custom color (hex)                          ║"
    echo "║    q) Quit                                            ║"
    echo "╚═══════════════════════════════════════════════════════╝"
    echo ""
}

run_pattern() {
    echo "Starting $1... (Ctrl+C to stop and return to menu)"
    sleep 1
    "$SCRIPT_DIR/$2"
}

set_color() {
    "$SCRIPT_DIR/solid.sh" "$1"
}

while true; do
    show_menu
    read -p "Select option: " choice
    case $choice in
        1) run_pattern "Rainbow Wave" "rainbow_wave.sh" ;;
        2) run_pattern "Breathing" "breathing.sh" ;;
        3) run_pattern "Police" "police.sh" ;;
        4) run_pattern "Fire" "fire.sh" ;;
        5) run_pattern "Ocean" "ocean.sh" ;;
        6) run_pattern "Rave" "rave.sh" ;;
        7) run_pattern "Matrix" "matrix.sh" ;;
        8) run_pattern "Knight Rider" "knight_rider.sh" ;;
        9) run_pattern "Aurora" "aurora.sh" ;;
        r) set_color "FF0000" ;;
        g) set_color "00FF00" ;;
        b) set_color "0000FF" ;;
        y) set_color "FFFF00" ;;
        p) set_color "8000FF" ;;
        c) set_color "00FFFF" ;;
        w) set_color "FFFFFF" ;;
        o) set_color "FF8000" ;;
        m) set_color "FF00FF" ;;
        x) set_color "000000" ;;
        s) read -p "Enter hex color (e.g., FF00FF): " hex; set_color "$hex" ;;
        q) set_color "FFFFFF"; echo "Goodbye! 👋"; exit 0 ;;
        *) echo "Invalid option" ;;
    esac
done
