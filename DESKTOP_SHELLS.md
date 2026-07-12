# 🖥️ Desktop Shells — Try Before You Pick

> These are **visual desktop shells** (bars, menus, widgets) — NOT terminal shells (Bash/Fish/Zsh).
> Your current setup: **II** running on **Quickshell** engine.

## Quick Comparison

| Shell | Engine | RAM | Looks like | Risk to current setup |
|-------|--------|-----|------------|----------------------|
| **II** (current) | Quickshell | ~200MB | Material You sidebar | — |
| **ii-vynx** | Quickshell | ~200MB | II with tweaks | Safe — overlays II folder |
| **sshell** | Quickshell | ~150MB | II lite, simpler | Safe — separate folder |
| **Ambxst** | Quickshell | ~200MB | Modern, feature-rich | Safe — standalone command |
| **JaKooLit** | waybar/rofi | ~80MB | Traditional Linux rice | Replaces config (backup protects you) |
| **Ax-Shell** | Quickshell | ~200MB | Old Ambxst | ❌ Dead — use Ambxst instead |

## Tree View

```
Quickshell-based (what you have now):
├── II (current)
├── ii-vynx (II upgraded)
├── sshell (II lite)
└── Ambxst (II pro — AI, OCR, game mode, etc.)

Traditional tools:
└── JaKooLit (waybar + rofi — lighter but different look)
```

## How to Try (Risk-Free)

```bash
# 1. BACKUP first
cp -a ~/.config ~/.config-backup-$(date +%Y%m%d)

# 2. Try one shell at a time
# Restore anytime:
#   rm -rf ~/.config && mv ~/.config-backup-* ~/.config
```

### ii-vynx
```
git clone https://github.com/vaguesyntax/ii-vynx.git --recurse-submodules
cp -r ii-vynx/dots/.config/quickshell/ii ~/.config/quickshell/
# Restart Quickshell (Super+Ctrl+R)
# Revert: restore ii folder from backup
```

### Ambxst
```
curl -sL get.axeni.de/ambxst | sh
ambxst install hyprland
ambxst  # launch it
# Revert: remove Ambxst line from hyprland.conf + delete ~/.local/share/ambxst/
```

### JaKooLit
```
git clone --depth=1 https://github.com/JaKooLit/Hyprland-Dots.git
cd Hyprland-Dots && ./copy.sh
# Revert: restore entire ~/.config from backup
```
