# Desktop Shells in This Repo

> This repo has multiple desktop shell configurations for Hyprland.
> Each uses a different framework, which determines how fast you can
> switch between them.

---

## Why Some Switch Instantly and Others Take Time

### Fast (instant switch) — Quickshell-based
Quickshell shells all run under the same `qs` process. Switching is
just loading a different QML config file — no compilation, no
dependency installs, no restart needed.

```
Kill qs → Launch qs with new config → Done in ~2 seconds
```

### Slow (minutes to hours) — Everything else
Fabric/Python shells need Python + Fabric installed with all deps.
Native C++ shells (like Noctalia) need to be compiled with meson/gcc.
Dotfile distributions (like ML4W) install dozens of packages.

```
Clone → Install deps (sudo) → Build (maybe) → Configure → Run
Can take 5 minutes to 1+ hour depending on the shell
```

---

## Currently Installed

| Shell | Framework | Status | Switch Time | Config Location |
|-------|-----------|--------|-------------|-----------------|
| **II** | Quickshell (QML) | ✅ Working | ~2 sec | `~/.config/quickshell/ii/` |
| **Ambxst** | Quickshell (QML) | ✅ Working | ~2 sec | `~/.config/ambxst/` |
| **DMS** | Quickshell (QML) | ✅ Installed | ~2 sec | `~/.config/DankMaterialShell/` |
| **sshell** | Quickshell (QML) | ✅ Working | ~2 sec | `~/.config/quickshell/sshell/` |

### Quick Switch Keybinds
- `Super+Shift+I` → II shell
- `Super+Shift+A` → Ambxst
- `Super+Shift+S` → sshell

---

## II Shell (`~/.config/quickshell/ii/`)
The main daily-driver shell. Originally from the illogical-impulse
project. Features:
- Bar with workspaces, clock, systray
- Notification popups
- AI assistant panel
- Launcher
- Translates to English (en_US)

### Switch: `Super+Shift+I` or `qs -c ii`

---

## Ambxst (`~/.config/ambxst/`)
Feature-rich shell forked from Ax-Shell. 9 built-in theme presets.

### All 9 Presets
| Preset | Author | Bar Position | Dock Theme | Bar Style |
|--------|--------|-------------|------------|-----------|
| Ambxst Default | Axenide | top | default | default |
| Caelestiax | Axenide | **left** | default | **squished** |
| Dotsquared | Axenide | top | **floating** | squished |
| Frutiger Aero | Axenide | top | **floating** | default |
| Frutiger Aqua | Luwiblu | **bottom** | **integrated** | default |
| GNOME | Axenide | top | floating | default |
| Liquid Glass | Axenide | top | floating | default |
| Manga | Axenide | top | default | default |
| Retro | Axenide | **bottom** | **integrated** | default |

Apply via: `ambxst-preset "Preset Name"` or use Super+Shift+C → Presets

### Features
- Dashboard (Super+D)
- App launcher (Super+Super_L)
- AI Assistant (Super+A)
- Clipboard (Super+V)
- Emoji picker (Super+.)
- Notes (Super+N)
- tmux manager (Super+T)
- Wallpaper picker (Super+,)
- Tools: OCR, color picker, QR scan, webcam (Super+S)
- Overview (Super+Tab)
- Power menu (Super+Escape)
- Screenshot (Super+Shift+S)
- Screen record (Super+Shift+R)

### Switch: `Super+Shift+A` or `ambxst`

---

## DankMaterialShell (DMS) (`~/.config/DankMaterialShell/`)
Another Quickshell-based shell with Material Design theming.
- Go-based CLI (`dms`) for management
- Material You color theming via Matugen

### Commands
```bash
dms run        # Launch DMS shell
dms doctor     # Check dependencies
dms config     # Manage config
```

### Switch: `dms run`

---

## sshell (`~/.config/quickshell/sshell/`)
A minimal secondary Quickshell config. Lightweight and simple.

### Switch: `Super+Shift+S` or `qs -p ~/.config/quickshell/sshell/shell.qml`

---

## Not Installed (For Reference)

| Shell | Framework | Why Not Installed |
|-------|-----------|-------------------|
| **Noctalia** | C++23 (native Wayland) | Needs `sudo pacman -S` for build deps (meson, gcc, 30+ libs) |
| **hyprfabricated** | Python/Fabric | Archived Jan 2026; needs system deps + sudo |
| **ML4W Dotfiles** | QML + Shell scripts | Replaces entire `~/.config/`; needs sudo for packages |

---

## Wallpapers
10 example wallpapers ship with Ambxst at:
`~/.local/src/ambxst/assets/wallpapers_example/ambxst-01.png` through `ambxst-10.png`

Apply via: `Super+,` (wallpaper picker) or `Super+W` (random)

---

## EWW Dashboard (Separate)
Not a shell — an overlay dashboard launched on demand.
- Binary: `~/.local/bin/eww`
- Config: `~/.config/eww/dashboard/`
- 3 layouts switchable via `launch_dashboard [1|2|3]`
- Keybinds: Super+E / Super+Shift+E / Super+Alt+E

---

## Summary

```
                    DESKTOP SHELLS IN THIS REPO
                    ┌─────────────────────────┐
                    │     Quickshell-based     │
                    │  (instant switch ~2sec)  │
                    ├─────────┬───────┬───────┤
                    │   II    │Ambxst │  DMS  │
                    │(daily)  │(rich) │(mtrl) │
                    └─────────┴───────┴───────┘
                           │
               ┌───────────┴───────────┐
               │                       │
          EWW Dashboard           Other shells
          (overlay only)         (not installed)
                                    │
                          ┌─────────┼─────────┐
                          │         │         │
                      Noctalia  hyprfab.   ML4W
                      (C++23)   (Python)  (QML)
```

Switch between installed shells instantly with `Super+Shift+I/A/S`.
Explore Ambxst's 9 presets with `ambxst-preset "name"`.
