#!/usr/bin/env python3
"""
System76 Serval WS (serval14) Keyboard RGB Dancing/Rainbow Script
For Arch Linux (omarchy)

Usage: sudo python3 keyboard_dance.py [mode]
Modes: rainbow, dance, breathe, wave, solid, discover
"""

import os
import sys
import time
import math
import glob
import colorsys
import signal

# ============================================================
# CONFIGURATION
# ============================================================

# Common System76 LED paths - script will auto-detect
POSSIBLE_LED_BASES = [
    "/sys/class/leds/system76::kbd_backlight",
    "/sys/class/leds/system76_acpi::kbd_backlight",
    "/sys/class/leds/kbd_backlight",
]

# Color zone files (System76 Serval typically has multiple zones)
COLOR_ZONES = ["color_left", "color_center", "color_right", "color_extra", "color"]
BRIGHTNESS_FILE = "brightness"
MAX_BRIGHTNESS_FILE = "max_brightness"

# Effect settings
RAINBOW_SPEED = 0.05  # seconds between updates
BREATHE_SPEED = 0.03
WAVE_SPEED = 0.02
DANCE_SPEED = 0.1

# ============================================================
# LED CONTROLLER CLASS
# ============================================================

class System76KeyboardLED:
    def __init__(self):
        self.led_base = None
        self.color_zones = []
        self.brightness_path = None
        self.max_brightness = 255
        self.running = True

        signal.signal(signal.SIGINT, self._signal_handler)
        signal.signal(signal.SIGTERM, self._signal_handler)

        self._detect_led_paths()

    def _signal_handler(self, sig, frame):
        print("\n🛑 Stopping effect...")
        self.running = False
        self.set_color("FFFFFF")  # Reset to white
        self.set_brightness(128)
        sys.exit(0)

    def _detect_led_paths(self):
        """Auto-detect LED control paths"""
        print("🔍 Detecting keyboard LED paths...")

        # Find the LED base path
        for base in POSSIBLE_LED_BASES:
            if os.path.exists(base):
                self.led_base = base
                print(f"  ✅ Found LED base: {base}")
                break

        if not self.led_base:
            # Try to find any system76/kbd related LEDs
            all_leds = glob.glob("/sys/class/leds/*")
            for led in all_leds:
                name = os.path.basename(led).lower()
                if "kbd" in name or "system76" in name:
                    self.led_base = led
                    print(f"  ✅ Found LED base: {led}")
                    break

        if not self.led_base:
            print("  ❌ No keyboard LED path found!")
            print("\n📋 Available LEDs in /sys/class/leds/:")
            for led in glob.glob("/sys/class/leds/*"):
                print(f"     - {led}")
            print("\n💡 You may need to install system76 drivers. See instructions below.")
            return False

        # Find color zone files
        for zone in COLOR_ZONES:
            zone_path = os.path.join(self.led_base, zone)
            if os.path.exists(zone_path):
                self.color_zones.append(zone_path)
                print(f"  ✅ Found color zone: {zone}")

        # Find brightness control
        brightness_path = os.path.join(self.led_base, BRIGHTNESS_FILE)
        if os.path.exists(brightness_path):
            self.brightness_path = brightness_path
            print(f"  ✅ Found brightness control")

            # Get max brightness
            max_path = os.path.join(self.led_base, MAX_BRIGHTNESS_FILE)
            if os.path.exists(max_path):
                with open(max_path, "r") as f:
                    self.max_brightness = int(f.read().strip())

        # List all available files for debugging
        print(f"\n📂 All files in {self.led_base}:")
        for item in os.listdir(self.led_base):
            item_path = os.path.join(self.led_base, item)
            if os.path.isfile(item_path):
                try:
                    with open(item_path, "r") as f:
                        val = f.read().strip()[:50]
                    print(f"     {item}: {val}")
                except:
                    print(f"     {item}: (not readable)")

        return bool(self.color_zones) or bool(self.brightness_path)

    def set_color(self, hex_color, zone_index=None):
        """Set color (hex format: RRGGBB)"""
        if not self.color_zones:
            return False

        # Clean hex color
        hex_color = hex_color.lstrip("#").upper()

        zones_to_set = self.color_zones if zone_index is None else [self.color_zones[zone_index]]

        for zone in zones_to_set:
            try:
                with open(zone, "w") as f:
                    f.write(hex_color)
            except Exception as e:
                print(f"Error setting {zone}: {e}")
                return False
        return True

    def set_zone_colors(self, colors):
        """Set different colors for each zone"""
        for i, color in enumerate(colors):
            if i < len(self.color_zones):
                self.set_color(color, i)

    def set_brightness(self, level):
        """Set brightness (0-max_brightness)"""
        if not self.brightness_path:
            return False
        try:
            level = max(0, min(self.max_brightness, level))
            with open(self.brightness_path, "w") as f:
                f.write(str(level))
            return True
        except Exception as e:
            print(f"Error setting brightness: {e}")
            return False

    def hsv_to_hex(self, h, s, v):
        """Convert HSV (0-1) to hex color"""
        r, g, b = colorsys.hsv_to_rgb(h, s, v)
        return f"{int(r*255):02X}{int(g*255):02X}{int(b*255):02X}"

    # ============================================================
    # EFFECTS
    # ============================================================

    def effect_rainbow(self):
        """Smooth rainbow cycling through all colors"""
        print("\n🌈 Rainbow mode - Ctrl+C to stop")
        hue = 0.0
        while self.running:
            color = self.hsv_to_hex(hue, 1.0, 1.0)
            self.set_color(color)
            hue = (hue + 0.01) % 1.0
            time.sleep(RAINBOW_SPEED)

    def effect_rainbow_wave(self):
        """Rainbow wave across zones"""
        print("\n🌊 Rainbow wave mode - Ctrl+C to stop")
        if len(self.color_zones) < 2:
            print("   (Need multiple zones for wave, falling back to rainbow)")
            return self.effect_rainbow()

        hue = 0.0
        while self.running:
            colors = []
            for i in range(len(self.color_zones)):
                zone_hue = (hue + (i * 0.2)) % 1.0
                colors.append(self.hsv_to_hex(zone_hue, 1.0, 1.0))
            self.set_zone_colors(colors)
            hue = (hue + 0.01) % 1.0
            time.sleep(WAVE_SPEED)

    def effect_dance(self):
        """Random color dancing/flashing"""
        print("\n💃 Dance mode - Ctrl+C to stop")
        import random
        while self.running:
            if len(self.color_zones) > 1:
                colors = [self.hsv_to_hex(random.random(), 1.0, 1.0) 
                         for _ in range(len(self.color_zones))]
                self.set_zone_colors(colors)
            else:
                color = self.hsv_to_hex(random.random(), 1.0, 1.0)
                self.set_color(color)
            time.sleep(DANCE_SPEED)

    def effect_breathe(self, color="FF0000"):
        """Breathing effect with brightness pulsing"""
        print(f"\n😮‍💨 Breathe mode (color: #{color}) - Ctrl+C to stop")
        self.set_color(color)
        t = 0
        while self.running:
            # Sine wave for smooth breathing
            brightness = int((math.sin(t) + 1) / 2 * self.max_brightness)
            self.set_brightness(brightness)
            t += 0.05
            time.sleep(BREATHE_SPEED)

    def effect_breathe_rainbow(self):
        """Breathing with color cycling"""
        print("\n🌈😮‍💨 Rainbow breathe mode - Ctrl+C to stop")
        t = 0
        hue = 0.0
        while self.running:
            color = self.hsv_to_hex(hue, 1.0, 1.0)
            self.set_color(color)
            brightness = int((math.sin(t) + 1) / 2 * self.max_brightness)
            self.set_brightness(brightness)
            t += 0.05
            hue = (hue + 0.005) % 1.0
            time.sleep(BREATHE_SPEED)

    def effect_strobe(self):
        """Fast strobe effect"""
        print("\n⚡ Strobe mode - Ctrl+C to stop")
        colors = ["FF0000", "00FF00", "0000FF", "FFFF00", "FF00FF", "00FFFF"]
        i = 0
        while self.running:
            self.set_color(colors[i % len(colors)])
            i += 1
            time.sleep(0.05)

    def effect_solid(self, color="FFFFFF"):
        """Set solid color"""
        print(f"\n🎨 Setting solid color: #{color}")
        self.set_color(color)
        self.set_brightness(self.max_brightness)


# ============================================================
# MAIN
# ============================================================

def print_usage():
    print("""
╔═══════════════════════════════════════════════════════════════╗
║     System76 Serval WS Keyboard RGB Controller                ║
║     For Arch Linux (omarchy)                                  ║
╚═══════════════════════════════════════════════════════════════╝

Usage: sudo python3 keyboard_dance.py [mode] [options]

Modes:
  rainbow       - Smooth rainbow color cycling
  wave          - Rainbow wave across zones
  dance         - Random color dancing
  breathe       - Breathing effect (add hex color, e.g., breathe FF0000)
  breathe-rgb   - Rainbow breathing
  strobe        - Fast strobe effect
  solid         - Solid color (add hex color, e.g., solid 00FF00)
  discover      - Show detected LED paths

Examples:
  sudo python3 keyboard_dance.py rainbow
  sudo python3 keyboard_dance.py solid FF5500
  sudo python3 keyboard_dance.py breathe 0000FF

""")


def print_install_instructions():
    print("""
╔═══════════════════════════════════════════════════════════════╗
║     INSTALLATION INSTRUCTIONS FOR ARCH LINUX                  ║
╚═══════════════════════════════════════════════════════════════╝

If keyboard LEDs are not detected, you may need to install System76 drivers:

1. Install system76-dkms (kernel driver):
   yay -S system76-dkms
   # or: paru -S system76-dkms

2. Install system76-acpi-dkms (ACPI driver for LED control):
   yay -S system76-acpi-dkms

3. Install keyboard configurator (optional GUI):
   yay -S system76-keyboard-configurator

4. After installation, reboot your system:
   sudo reboot

5. Verify the driver loaded:
   lsmod | grep system76

6. Check if LED paths appear:
   ls -la /sys/class/leds/ | grep system76

Alternative: system76-firmware-daemon
   yay -S system76-firmware system76-firmware-daemon
   sudo systemctl enable --now system76-firmware-daemon

""")


if __name__ == "__main__":
    print_usage()

    if os.geteuid() != 0:
        print("⚠️  Warning: This script typically requires root privileges.")
        print("   Run with: sudo python3 keyboard_dance.py [mode]\n")

    kbd = System76KeyboardLED()

    if not kbd.color_zones and not kbd.brightness_path:
        print_install_instructions()
        sys.exit(1)

    # Parse command line arguments
    mode = sys.argv[1].lower() if len(sys.argv) > 1 else "rainbow"
    extra_arg = sys.argv[2] if len(sys.argv) > 2 else None

    print(f"\n▶️  Starting mode: {mode}")
    kbd.set_brightness(kbd.max_brightness)

    if mode == "rainbow":
        kbd.effect_rainbow()
    elif mode == "wave":
        kbd.effect_rainbow_wave()
    elif mode == "dance":
        kbd.effect_dance()
    elif mode == "breathe":
        color = extra_arg or "FF0000"
        kbd.effect_breathe(color)
    elif mode == "breathe-rgb" or mode == "breathe-rainbow":
        kbd.effect_breathe_rainbow()
    elif mode == "strobe":
        kbd.effect_strobe()
    elif mode == "solid":
        color = extra_arg or "FFFFFF"
        kbd.effect_solid(color)
    elif mode == "discover":
        print("Discovery complete. See paths above.")
    else:
        print(f"Unknown mode: {mode}")
        print_usage()
