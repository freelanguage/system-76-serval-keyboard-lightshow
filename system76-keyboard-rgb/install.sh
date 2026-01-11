#!/bin/bash
#
# Installation script for System76 Keyboard RGB
# For Arch Linux (omarchy)
#

set -e
echo "╔═══════════════════════════════════════════════════════════════╗"
echo "║  System76 Keyboard RGB Installer for Arch Linux              ║"
echo "╚═══════════════════════════════════════════════════════════════╝"

# Check root
if [ "$EUID" -ne 0 ]; then
    echo "❌ Please run as root: sudo ./install.sh"
    exit 1
fi

echo ""
echo "📦 Step 1: Installing System76 drivers from AUR..."
echo "   (This requires an AUR helper like yay or paru)"
echo ""

# Check for AUR helper
if command -v yay &> /dev/null; then
    AUR_HELPER="yay"
elif command -v paru &> /dev/null; then
    AUR_HELPER="paru"
else
    echo "⚠️  No AUR helper found (yay/paru)"
    echo "   Install yay first: git clone https://aur.archlinux.org/yay.git && cd yay && makepkg -si"
    echo "   Then re-run this script."
    echo ""
    echo "   Or install manually:"
    echo "   yay -S system76-dkms system76-acpi-dkms system76-firmware"
    AUR_HELPER=""
fi

if [ -n "$AUR_HELPER" ]; then
    echo "Using AUR helper: $AUR_HELPER"
    echo ""
    read -p "Install System76 drivers? (y/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        # Run as the original user for AUR
        SUDO_USER_HOME=$(getent passwd "$SUDO_USER" | cut -d: -f6)
        sudo -u "$SUDO_USER" $AUR_HELPER -S --needed system76-dkms system76-acpi-dkms
    fi
fi

echo ""
echo "📦 Step 2: Installing keyboard RGB scripts..."
cp keyboard_dance.py /usr/local/bin/
cp keyboard_rainbow.sh /usr/local/bin/
chmod +x /usr/local/bin/keyboard_dance.py
chmod +x /usr/local/bin/keyboard_rainbow.sh
echo "   ✅ Scripts installed to /usr/local/bin/"

echo ""
echo "📦 Step 3: Installing systemd service..."
cp keyboard-rainbow.service /etc/systemd/system/
systemctl daemon-reload
echo "   ✅ Service installed"

echo ""
echo "╔═══════════════════════════════════════════════════════════════╗"
echo "║  ✅ Installation Complete!                                    ║"
echo "╚═══════════════════════════════════════════════════════════════╝"
echo ""
echo "📋 Usage:"
echo ""
echo "  Run rainbow effect:"
echo "    sudo keyboard_dance.py rainbow"
echo "    sudo keyboard_rainbow.sh rainbow"
echo ""
echo "  Other modes:"
echo "    sudo keyboard_dance.py dance      # Random colors"
echo "    sudo keyboard_dance.py wave       # Rainbow wave"
echo "    sudo keyboard_dance.py breathe    # Breathing effect"
echo "    sudo keyboard_dance.py solid FF5500  # Solid color"
echo ""
echo "  Enable auto-start on boot:"
echo "    sudo systemctl enable keyboard-rainbow"
echo "    sudo systemctl start keyboard-rainbow"
echo ""
echo "  Stop service:"
echo "    sudo systemctl stop keyboard-rainbow"
echo ""
echo "⚠️  If LEDs don't work, reboot after driver installation!"
