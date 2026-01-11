# 🌈 System76 Serval WS Keyboard RGB Controller

Rainbow and dancing color effects for your System76 Serval WS (serval14) keyboard
backlights on Arch Linux (omarchy).

## Quick Start

```bash
# 1. Copy this folder to your laptop
# 2. Run the installer
cd system76-keyboard-rgb
sudo ./install.sh

# 3. Run rainbow effect
sudo keyboard_dance.py rainbow
```

## Manual Driver Installation

If the installer doesn't work, install drivers manually:

```bash
# Install AUR helper if needed
git clone https://aur.archlinux.org/yay.git
cd yay
makepkg -si

# Install System76 drivers
yay -S system76-dkms
yay -S system76-acpi-dkms
yay -S system76-firmware  # optional

# Reboot
sudo reboot

# Verify drivers loaded
lsmod | grep system76
ls -la /sys/class/leds/ | grep -i system76
```

## Available Effects

| Mode | Description | Command |
|------|-------------|--------|
| 🌈 rainbow | Smooth rainbow cycling | `sudo keyboard_dance.py rainbow` |
| 🌊 wave | Rainbow wave across zones | `sudo keyboard_dance.py wave` |
| 💃 dance | Random color dancing | `sudo keyboard_dance.py dance` |
| 😮‍💨 breathe | Pulsing brightness | `sudo keyboard_dance.py breathe FF0000` |
| 🌈😮‍💨 breathe-rgb | Rainbow + breathing | `sudo keyboard_dance.py breathe-rgb` |
| ⚡ strobe | Fast color strobe | `sudo keyboard_dance.py strobe` |
| 🎨 solid | Solid color | `sudo keyboard_dance.py solid 00FF00` |

## Auto-Start on Boot

```bash
sudo systemctl enable keyboard-rainbow
sudo systemctl start keyboard-rainbow
```

## LED Paths (for reference)

System76 laptops typically expose LED control at:
- `/sys/class/leds/system76::kbd_backlight/`
  - `brightness` - Brightness level (0-255)
  - `color_left` - Left zone color (hex: RRGGBB)
  - `color_center` - Center zone color
  - `color_right` - Right zone color
  - `color_extra` - Extra zone (if available)

## Troubleshooting

1. **LEDs not detected**: Reboot after installing drivers
2. **Permission denied**: Run with `sudo`
3. **No system76 in lsmod**: DKMS module may have failed, check `dkms status`
4. **Only brightness, no color**: Your model may only support white backlight

## GUI Alternative

```bash
yay -S system76-keyboard-configurator
system76-keyboard-configurator
```

---
Made for System76 Serval WS (serval14) on Arch Linux (omarchy) 🐧
