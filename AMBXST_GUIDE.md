# 🚀 Ambxst — Quickshell Desktop Shell

> **Engine:** Quickshell (QtQuick/QML) — same as II
> **Author:** Axenide — successor to Ax-Shell  
> **Stars:** ⭐ 1.7k — active, well-maintained  
> **Installed size:** ~20MB (configs + scripts)

## What is Ambxst?

A complete desktop shell for Hyprland — bar, dock, notifications, app launcher,
lockscreen, dashboard, and 30+ built-in features. All in one QML app.

```
┌─────────────────────────────────────────────────────────────────────┐
│                        🖥️ AMBXST SHELL                              │
│                                                                     │
│  ┌──────────┐  ┌──────────────────────────────────┐  ┌──────────┐  │
│  │          │  │         BAR (top/bottom)          │  │          │  │
│  │  DOCK    │  │  Apps │ Workspaces │ Tray │ Clock │  │  DOCK    │  │
│  │  (side)  │  └──────────────────────────────────┘  │  (side)  │  │
│  │          │         │                              │          │  │
│  │          │    ┌────┴─────┐                        │          │  │
│  │          │    │  NOTCH   │  ← Dynamic Island      │          │  │
│  │          │    │ (launcher│                         │          │  │
│  │          │    │  dashboard                          │          │  │
│  │          │    │  notifications)                    │          │  │
│  │          │    └──────────┘                         │          │  │
│  │          │                                          │          │  │
│  │          │    ┌──────────────────┐                  │          │  │
│  │          │    │   DESKTOP       │                  │          │  │
│  │          │    │  (widgets, icons)│                  │          │  │
│  │          │    └──────────────────┘                  │          │  │
│  └──────────┘                                          └──────────┘  │
│                                                                     │
│  ┌──────────────────────────────────────────────────────────────┐   │
│  │  📋 DASHBOARD  🔍 OVERVIEW  🔒 LOCKSCREEN  ⚡ POWER MENU     │   │
│  └──────────────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────────────┘
```

## Features

```
┌────────────────────────────────────────────────────────────────────┐
│  🎯 Built-in (no extra apps needed):                               │
│                                                                     │
│  ├── 📊 System monitor (CPU, RAM, disk, network, GPU, temps)       │
│  ├── 📋 Clipboard manager (history + search)                       │
│  ├── 🎨 Theme switcher (presets + live preview)                    │
│  ├── 🔍 App launcher (search apps, files, emoji, clipboard)        │
│  ├── 📝 Quick notes (sticky notes widget)                          │
│  ├── 🌤️ Weather widget                                             │
│  ├── 🎵 Media controls (MPRIS integration)                         │
│  ├── 📸 Screen capture + recording (wf-recorder)                   │
│  ├── 🎯 Color picker                                               │
│  ├── 🔤 OCR (screen text recognition)                              │
│  ├── 📱 QR/barcode scanner                                         │
│  ├── 🎮 Game mode (performance profile)                            │
│  ├── 🌙 Night mode (blue light filter)                             │
│  ├── 🤖 AI Assistant (Gemini, Ollama, OpenAI, etc.)                │
│  ├── 🧠 tmux session manager                                       │
│  ├── 📶 Wi-Fi manager                                              │
│  ├── 🔵 Bluetooth manager                                          │
│  ├── 🔊 Audio mixer + EasyEffects integration                      │
│  ├── ⚡ Power profile manager                                      │
│  ├── 🔋 Power menu (lock, logout, shutdown, reboot, suspend)       │
│  └── 🖥️ Multi-monitor support                                      │
└────────────────────────────────────────────────────────────────────┘
```

## vs II (what you have now)

| Feature | II | Ambxst |
|---------|----|--------|
| Engine | Quickshell | Quickshell |
| Look | Material You sidebar | Modern, macOS/Windows hybrid |
| AI Assistant | Gemini only | Gemini + Ollama + OpenAI + more |
| Built-in clipboard | ❌ | ✅ |
| OCR / QR scanner | ❌ | ✅ |
| Screen recording | ❌ | ✅ |
| Game mode | ❌ | ✅ |
| Theme presets | ❌ (manual) | ✅ (built-in) |
| Setup style | Replaces config | Non-intrusive (`ambxst` command) |

## Install & Try

```bash
# 1. Backup current config (safety net)
cp -a ~/.config ~/.config-backup-$(date +%Y%m%d)

# 2. Install Ambxst (Arch/Fedora/NixOS)
curl -sL get.axeni.de/ambxst | sh

# 3. Add to Hyprland (adds 1 import line)
ambxst install hyprland

# 4. Launch it
ambxst

# To stop: ambxst quit
# To remove fully: ambxst goodbye
```

## Files & Locations

| Path | Purpose |
|------|---------|
| `~/.local/share/ambxst/` | Main installation (scripts, presets, shell.qml) |
| `~/.config/ambxst/` | Your config (theme, bar, dock, etc. JSON files) |
| `~/.local/state/ambxst/` | Runtime state (cache, colors, logs) |
| `~/.cache/ambxst/colors.json` | Live-generated color palette from wallpaper |

## Keybinds

| Key | Action |
|-----|--------|
| `Super+Shift+A` | Launch Ambxst shell |
| `Super+Shift+I` | Switch back to II shell |
| `Super+A` | Open Ambxst Dashboard |
| `Super+D` | Open Ambxst Launcher |

## Revert (Go Back to II)

```bash
ambxst remove hyprland   # Remove the Hyprland import line
rm -rf ~/.local/src/ambxst ~/.config/ambxst ~/.local/state/ambxst ~/.cache/ambxst
rm -f ~/.local/bin/ambxst
# Restart Quickshell → II is back
# Or: Super+Shift+I
```
