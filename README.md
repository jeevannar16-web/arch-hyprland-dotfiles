# arch-hyprland-dotfiles

My personal Arch Linux + Hyprland dotfiles. Based on [end-4/dots-hyprland](https://github.com/end-4/dots-hyprland) with the **Illogical-Impulse** theme suite, plus custom shell configs, opencode integration, and Nepali calendar support.

## Quick Start

```bash
# Install packages
sudo pacman -S --needed - < packages/official-packages.txt
yay -S --needed - < packages/aur-packages.txt

# Copy configs
cp -r shell/* ~/.config/
cp -r hypr/* ~/.config/hypr/
cp -r kitty/* ~/.config/kitty/
cp -r opencode/* ~/.config/opencode/
cp scripts/* ~/.local/bin/
cp misc/gitconfig ~/.gitconfig
```

## Contents

| Directory | What |
|-----------|------|
| `shell/` | Fish + Bash configs with opencode helpers |
| `hypr/` | Hyprland WM, idle daemon, lock screen |
| `kitty/` | Kitty terminal with Dank theme |
| `opencode/` | opencode AI agent TUI settings |
| `scripts/` | Wallpaper switcher, mouse accel, Nepali date |
| `misc/` | Git config |
| `packages/` | Full package lists for reinstalling |

## Features

- **Fish shell** with custom opencode session resolver, help command, and completions
- **Mouse acceleration** via Python evdev for low-DPI wireless mice (3x multiplier)
- **Random wallpaper** on each login from `~/Pictures/Wallpapers`
- **Auto-lock** after 5min idle, display off after 10min
- **Nepali (Bikram Sambat) calendar** support via quickshell IPC

## Notes

- Your wallpaper directory: `~/Pictures/Wallpapers`
- Git remote is already configured — update `misc/gitconfig` with your info
- See `SYSTEM_INFO.md` for full system details and package lists
