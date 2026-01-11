# 🎹 Let There Be Keylights!

**Keyboard lighting patterns for System76 Serval on Omarchy Linux**

Custom RGB lighting effects for the 4-zone keyboard backlight.

## 🚀 Quick Start

```bash
# Run the interactive launcher
sudo ./keylight.sh

# Or run patterns directly
sudo ./patterns/rainbow_wave.sh
sudo ./patterns/fire.sh
```

> **Note:** Requires `sudo` to write to `/sys/class/leds/`

## 🎨 Available Patterns

| Pattern | Description | Usage |
|---------|-------------|-------|
| 🌈 Rainbow Wave | Flowing spectrum across zones | `rainbow_wave.sh [speed]` |
| 💨 Breathing | Gentle brightness pulse | `breathing.sh [color] [speed]` |
| 🚨 Police | Red/Blue alternating flash | `police.sh [speed]` |
| 🔥 Fire | Flickering flame effect | `fire.sh` |
| 🌊 Ocean | Calming blue waves | `ocean.sh [speed]` |
| 🎉 Rave | Fast random color strobing | `rave.sh [speed]` |
| 💊 Matrix | Green digital rain | `matrix.sh [speed]` |
| 🚗 Knight Rider | KITT scanner effect | `knight_rider.sh [color] [speed]` |
| 🌌 Aurora | Northern lights pastels | `aurora.sh [speed]` |
| ⬜ Solid | Set single color | `solid.sh <hex_color>` |

## ⚙️ Keyboard Zones

The System76 Serval has 4 RGB zones:
- `color_left` - Left side of keyboard
- `color_center` - Center area
- `color_right` - Right side
- `color_extra` - Extra keys/numpad

## 🔧 Customization

Edit `patterns/keylight_lib.sh` to add custom colors or modify the base functions.

### Color Format
Colors are 6-digit hex RGB without the `#` prefix:
- Red: `FF0000`
- Green: `00FF00`
- Cyan: `00FFFF`

### Speed Parameter
Most patterns accept a speed parameter (in seconds):
```bash
./patterns/rainbow_wave.sh 0.05  # Faster
./patterns/rainbow_wave.sh 0.5   # Slower
```

## 📁 Structure

```
let_there_be_keylights/
├── keylight.sh          # Interactive launcher
├── README.md
└── patterns/
    ├── keylight_lib.sh  # Shared functions & colors
    ├── rainbow_wave.sh
    ├── breathing.sh
    ├── police.sh
    ├── fire.sh
    ├── ocean.sh
    ├── rave.sh
    ├── matrix.sh
    ├── knight_rider.sh
    ├── aurora.sh
    └── solid.sh
```

## 🛑 Stopping Patterns

Press `Ctrl+C` to stop any running pattern. Colors reset to white.

---
*Made for System76 Serval running Omarchy Linux* 🐧
