# Setup Guide — Fresh Arch Linux Install

## What Each Part Does

### Core System (must have)
| Component | What it is | How to get it |
|-----------|-----------|---------------|
| **Hyprland** | Window manager (tiling/compositor) | `illogical-impulse-hyprland` meta-package |
| **Quickshell** | Widget/shell system (panel, notifications) | `quickshell` — part of Illogical-Impulse |
| **Kitty** | GPU-accelerated terminal | `kitty.conf` + Dank theme files |
| **SDDM** | Login/display manager | `sddm` package |
| **Fish shell** | Primary shell with custom functions | `fish` package + our configs |

### Illogical-Impulse Theme Suite (the "implause" you mentioned)
This is the visual foundation. It's a meta-package collection that installs:
- Hyprland with pre-configured settings
- Quickshell (widgets, panels, notifications)
- Waybar (status bar)
- Wofi (app launcher)
- Cava (audio visualizer)
- Kvantum + GTK theme (appearance)
- Fonts (Space Grotesk, Readex Pro, Material Symbols)
- SDDM theme
- Cursor theme (Bibata Modern)

**Our dotfiles customize these defaults** — they override specific settings (keybinds, mouse, exec-once, etc.) on top of Illogical-Impulse.

### Customizations (our files)
| File | What it changes |
|------|----------------|
| `hypr/custom/general.lua` | Mouse speed, accel profile |
| `hypr/custom/execs.lua` | Auto-start mouse accel script |
| `hypr/custom/keybinds.lua` | Custom keybinds (wallpaper, calendar) |
| `hypr/hypridle.conf` | Lock after 5min, display off after 10min |
| `hypr/hyprlock.conf` | Lock screen appearance |
| `kitty/*` | Terminal colors, tabs, search |
| `shell/fish/*` | Fish shell config + opencode helpers |
| `scripts/*` | Wallpaper randomizer, mouse speed booster |

## Best Approach for a Fresh Install

### Option A: Full Illogical-Impulse (recommended — 1 hour)
```bash
# 1. Install Arch Linux base
# 2. Install Illogical-Impulse (brings everything)
yay -S illogical-impulse-hyprland illogical-impulse-basic \
       illogical-impulse-fonts-themes illogical-impulse-kde

# 3. Apply our dotfiles
git clone https://github.com/jeevannar16-web/arch-hyprland-dotfiles ~/dotfiles
cp -r ~/dotfiles/shell/* ~/.config/
cp -r ~/dotfiles/hypr/* ~/.config/hypr/
cp -r ~/dotfiles/kitty/* ~/.config/kitty/
cp ~/dotfiles/misc/gitconfig ~/.gitconfig

# 4. Install our extras
sudo pacman -S opencode python-evdev
pip3 install --user --break-system-packages evdev
cp ~/dotfiles/opencode/* ~/.config/opencode/
cp ~/dotfiles/scripts/* ~/.local/bin/
```

### Option B: Minimal (just the dotfiles, no bloat — 15 min)
```bash
# 1. Install Arch + Hyprland + Fish
sudo pacman -S hyprland kitty fish git

# 2. Copy only the configs you want
git clone https://github.com/jeevannar16-web/arch-hyprland-dotfiles ~/dotfiles
cp ~/dotfiles/shell/fish/config.fish ~/.config/fish/
cp ~/dotfiles/kitty/kitty.conf ~/.config/kitty/
# ... pick what you need

# 3. Skip Illogical-Impulse parts (Quickshell, widgets)
#    You'll need your own status bar / launcher
```

### Option C: Use the package lists as reference
The `packages/` folder has everything installed on THIS machine. On a new machine, install only what you need:
```bash
# Don't blindly install all 117 packages — pick selectively
sudo pacman -S --needed base-devel git fish kitty hyprland opencode
yay -S illogical-impulse-hyprland  # only if you want the theme
```

## What NOT to copy blindly
| File | Reason |
|------|--------|
| `packages/*` | Reference only — has everything from this machine |
| `shell/fish/fish_variables` | Contains session IDs, machine-specific data |
| `hypr/hyprland/hyprland/` | Default LL logical-Impulse modules (re-installed with package) |
| `misc/gitconfig` | Update username/email for your new machine |

## Key Decision
Do you want the **Illogical-Impulse** look (panels, widgets, themes) on the new machine? If yes, Option A. If you want a clean Hyprland with just the essential configs, Option B.
