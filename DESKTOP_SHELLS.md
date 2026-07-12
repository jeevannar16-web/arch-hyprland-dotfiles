# 🖥️ DESKTOP SHELLS — Complete Visual Guide

```
╔═══════════════════════════════════════════════════════════════════╗
║  What desktop shells are, which ones are installed,              ║
║  why some switch instantly and others take time,                 ║
║  and where you should start.                                     ║
╚═══════════════════════════════════════════════════════════════════╝
```

---

## ⏱️ INSTALL TIME QUICK REFERENCE

```
SHELL               TYPE              INSTALL TIME    SUDO NEEDED   EASY?     GITHUB
═══════════════════════════════════════════════════════════════════════════════════════════
Ambxst              Quickshell (QML)    2-3 minutes     No (curl)    ✅        Axenide/ax-shell
II                  Quickshell (QML)    2-3 minutes     No (AUR)     ✅        clsty/illogical-impulse
Tripathiji          Quickshell (QML)    2-3 minutes     No (git)     ✅        tripathiji1312/quickshell
Rumda               Quickshell (QML)    2-3 minutes     No (git)     ✅        Nytril-ark/rumda
DMS                 Quickshell (QML)    2-3 minutes     Yes (pacman) ✅        AvengeMedia/DankMaterialShell
sshell              Quickshell (QML)    2-3 minutes     No (manual)  ✅        (extracted from II)
───────────────────────────────────────────────────────────────────────────────────────────
Noctalia            C++23 native       30-60 minutes    Yes (bldeps) ❌        noctalia-dev/noctalia-shell
hyprfabricated      Python/Fabric       5-30 minutes    Yes (pacman) ❌        notusknot/hyprfabricated
ML4W Dotfiles       QML + Shell        10-30 minutes    Yes (pacman) ❌        mylinuxforwork/dotfiles
```

- **Quickshell shells** = fastest to install (just clone + copy config)
- **C++ shells** = slowest (need compiler + 30+ libraries)
- **Python shells** = medium (need pip + system deps)
- **Sudo needed** = blocked on this system, but you can try

---

## ▸ WHAT IS A "DESKTOP SHELL"?

```
┌─────────────────────────────────────────────────────────────────────────────┐
│  A desktop shell is the VISUAL LAYER on top of your compositor.             │
│  It provides:                                                               │
│                                                                             │
│   ┌──────────┐  ┌──────────┐  ┌──────────────┐  ┌──────────┐              │
│   │  Bar     │  │  Dock    │  │  Launcher     │  │ Notifica- │              │
│   │ workspace│  │ app icons│  │  (app drawer) │  │ -tions   │              │
│   │ clock    │  │          │  │               │  │          │              │
│   └──────────┘  └──────────┘  └──────────────┘  └──────────┘              │
│                                                                             │
│   ┌──────────┐  ┌──────────┐  ┌──────────────┐  ┌──────────┐              │
│   │ Lock     │  │ Wall-    │  │ Dashboard     │  │ OSD      │              │
│   │ Screen   │  │ paper    │  │ (system stats)│  │ (volume) │              │
│   └──────────┘  └──────────┘  └──────────────┘  └──────────┘              │
│                                                                             │
│  Without a shell, you just see a blank wallpaper and can't do much.         │
│  The shell makes your desktop feel like a complete OS.                     │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## ▸ THE BIG PICTURE — WHERE SHELLS FIT

```
                    ┌──────────────────────────────────────┐
                    │         HARDWARE (CPU, GPU, RAM)     │
                    └────────────────┬─────────────────────┘
                                     │
                    ┌──────────────────────────────────────┐
                    │         LINUX KERNEL                 │
                    └────────────────┬─────────────────────┘
                                     │
                    ┌──────────────────────────────────────┐
                    │     WAYLAND (display protocol)       │
                    └────────────────┬─────────────────────┘
                                     │
                    ┌──────────────────────────────────────┐
                    │     HYPRLAND (compositor)            │
                    │  Manages windows, animations, input  │
                    └────────────────┬─────────────────────┘
                                     │
               ┌─────────────────────┼─────────────────────┐
               ▼                     ▼                     ▼
     ┌─────────────────────┐ ┌───────────────┐ ┌─────────────────────┐
     │   QUICKSHELL SHELLS │ │  EWW OVERLAY │ │  FABRIC / NATIVE    │
     │  (II, Ambxst, DMS)  │ │ (dashboard)  │ │  shells (not here)  │
     │                     │ │               │ │                     │
     │  ★ Instant switch   │ │  On-demand   │ │  Need compile/      │
     │  ★ Same process     │ │  overlay     │ │  install (slow)     │
     │  ★ Different QML    │ │  not a shell │ │                     │
     └─────────────────────┘ └───────────────┘ └─────────────────────┘
```

---

## ▸ SPEED COMPARISON — WHY THE DIFFERENCE?

```
QUICKSHELL SHELLS (II, Ambxst, Tripathiji, DMS, sshell)
═══════════════════════════════════════════════════════════════
  Switch time:  ~2 seconds
  Why so fast?  All share the same `qs` process.
                Switching = load a different QML file.
                No compilation. No package install. No restart.

  Flow:  Kill qs → Start qs with new config → Done
         [████████░░░░░░░░░░░░░░░░]  2 sec

FABRIC/PYTHON SHELLS (hyprfabricated, Ax-Shell)
═══════════════════════════════════════════════════════════════
  Setup time:   5-30 minutes (if sudo available)
  Why so slow?  Needs Python + Fabric + PyGObject + system deps
                pip install · pacman -S · clone · configure

  Flow:  Clone → Install deps → pip install → Config → Run
         [████████░░░░░░░░░░░░░░░░░░░░░░░░░░░]  5-30 min

NATIVE C++ SHELLS (Noctalia)
═══════════════════════════════════════════════════════════════
  Setup time:   15-60 minutes (if sudo available)
  Why so slow?  Needs meson + gcc + 30+ system libraries
                Compile from source. Link. Install.

  Flow:  Install deps → meson configure → ninja build → Install
         [████████░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░]  15-60 min

DOTFILE DISTROS (ML4W)
═══════════════════════════════════════════════════════════════
  Setup time:   10-30 minutes (if sudo available)
  Why involved? Installs many packages via pacman
                Replaces entire ~/.config/
                Big download + setup script

  Flow:  curl script → pacman packages → Config copy → Done
         [████████░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░]  10-30 min
```

---

## ▸ INSTALLED SHELLS — SIDE BY SIDE

```
FEATURE              II            AMBXST              TRIPATHIJI        DMS
═══════════════════════════════════════════════════════════════════════════════════
Framework            Quickshell    Quickshell          Quickshell        Quickshell
Config format        QML + JSON    12 JSON files       JSON + pywal      JSON
Switch keybind       Super+Shift+I Super+Shift+A       Super+Shift+T     dms run
Themes               1 (built-in)  9 presets           pywal dynamic     1
Dashboard            ✗             ✓ (Super+D)         ✓                 ✗
AI Assistant         ✓             ✓ (Super+A)         ✗                 ✗
App Launcher         ✓             ✓ (Super+Super_L)   ✗
Clipboard            ✗             ✓ (Super+V)         ✗
Emoji picker         ✗             ✓ (Super+.)         ✗
Notes                ✗             ✓ (Super+N)         ✗
Wallpaper picker     ✗             ✓ (Super+,)         ✗
Screenshot           ✗             ✓ (Super+Shift+S)   ✗
Screen record        ✗             ✓ (Super+Shift+R)   ✗
Color picker         ✗             ✓ (Super+S)         ✗
OCR                  ✗             ✓ (Super+S)         ✗
Workspace overview   ✗             ✓ (Super+Tab)       ✗
Power menu           ✗             ✓ (Super+Escape)    ✗
Lock screen          ✗             ✓ (Super+L)         ✗
tmux manager         ✗             ✓ (Super+T)         ✗
Weather              ✗             ✓ (in dashboard)    ✗
System monitor       ✗             ✓ (in dashboard)    ✗
────────────────────────────────────────────────────────────────
FEATURE RATING       ████░░ 40%   ██████████ 100%     ██████░ 60%     ██░░░░ 20%
```

---

## ▸ AMBXST — ALL 9 PRESETS VISUALIZED

```
PRESET            BAR POSITION        DOCK THEME       BAR STYLE
══════════════════════════════════════════════════════════════════
Ambxst Default    ─── Top ───         Default          Default
Caelestiax        │ Left │            Default          Squished
Dotsquared        ─── Top ───         Floating          Squished
Frutiger Aero     ─── Top ───         Floating          Default
Frutiger Aqua     ── Bottom ──        Integrated        Default
GNOME             ─── Top ───         Floating          Default
Liquid Glass      ─── Top ───         Floating          Default
Manga             ─── Top ───         Default           Default
Retro             ── Bottom ──        Integrated        Default
```

### How Each Preset Looks

```
█ Ambxst Default  →  Standard top bar + bottom dock. Clean baseline.
█ Caelestiax      →  Bar on LEFT side. Squished pills. Different vibe.
█ Dotsquared      →  Top bar (squished) + FLOATING dock (detached icons).
█ Frutiger Aero   →  Top bar + Floating dock. Teal/cyan aesthetic.
█ Frutiger Aqua   →  Bar on BOTTOM + Dock INTEGRATED into bar. Aqua tones.
█ GNOME           →  Top bar + Floating dock + Frame. GNOME-inspired layout.
█ Liquid Glass    →  Top bar + Floating dock. Glassy translucent look.
█ Manga           →  Top bar + Default dock + Frame. Clean & simple.
█ Retro           →  Bar on BOTTOM + Dock integrated + Frame + border.
```

### Apply a Preset

```bash
ambxst-preset "Preset Name"
# or use: Super+Shift+C → Presets tab → Click a preset

# List all available:
ambxst-preset
```

---

## ▸ NOT INSTALLED — FOR REFERENCE

```
SHELL           FRAMEWORK       STARS   INSTALL TIME    GITHUB                          BLOCKER
═══════════════════════════════════════════════════════════════════════════════════════════════════
Noctalia        C++23 native    8.6k    15-60 min       noctalia-dev/noctalia-shell     Needs sudo for
                (Wayland+GL)                                                             30+ build deps

hyprfabricated  Python/Fabric   180     5-30 min        notusknot/hyprfabricated        Archived Jan 2026.
                (Ax-Shell fork)                                                          Needs sudo + Fabric

ML4W dotfiles   QML+Shell       4.9k    10-30 min       mylinuxforwork/dotfiles         Replaces whole
                                                                                         ~/.config/. Needs
                                                                                         sudo for packages
```

---

## ▸ DECISION TREE — WHICH SHELL FOR YOU?

```
                    ┌─────────────────────────┐
                    │  NEW TO HYPRLAND?       │
                    └────────────┬────────────┘
                                 │
                     ┌───────────┴───────────┐
                     │                       │
                     ▼                       ▼
          ┌────────────────────┐   ┌────────────────────┐
          │  YES               │   │  NO                │
          └────────┬───────────┘   └────────┬───────────┘
                   │                        │
                   ▼                        ▼
          ┌──────────────────┐    ┌─────────────────────┐
          │  Start with II   │    │  Want more features? │
          │  ★ Simple        │    └──────────┬──────────┘
          │  ★ Clean         │          YES  │      NO
          │  ★ Daily driver  │           │   │       │
          └──────────────────┘           │   │       │
                                         ▼   │       ▼
                                   ┌────────┐│ ┌──────────┐
                                   │ AMBXST ││ │  STAY ON │
                                   │ 9 themes││ │  II      │
                                   │ all fea-││ │          │
                                   │ tures!  ││ │          │
                                   └─────────┘│ └──────────┘
                                              │
                                              ▼
                                     ┌────────────────┐
          │  Want minimal  │
          │  + material?   │
          └───────┬────────┘
               │       │
               ▼       ▼
          ┌────────┐ ┌──────────┐
          │  DMS   │ │TRIPATHIJI│
          │(mtrl)  │ │ pywal    │
          └────────┘ │ bar+dash │
                     │ +sidebar │
                     └──────────┘
```

---

## ▸ QUICK COMMANDS

```bash
# Switch between installed shells
Super+Shift+I    →  II (github.com/clsty/illogical-impulse)
Super+Shift+A    →  Ambxst (github.com/Axenide/ax-shell)
Super+Shift+S    →  sshell (minimal, extracted from II)
Super+Shift+T    →  Tripathiji (github.com/tripathiji1312/quickshell)
Super+Shift+R    →  Rumda (github.com/Nytril-ark/rumda)
dms run          →  DMS (github.com/AvengeMedia/DankMaterialShell)

# Switch Ambxst themes
ambxst-preset                          # List all presets
ambxst-preset "Frutiger Aqua"          # Apply a theme
ambxst-preset "Ambxst Default"         # Back to default

# Reload current shell
ambxst reload                          # Reload Ambxst

# See what's active
cat ~/.config/ambxst/config/.active_preset
```

---

## ▸ RELATED FILES

```
📄 KEYBINDS.md        →  All keyboard shortcuts
📄 SHELLS.md          →  CLI shells (Fish, Zsh, Bash)
📄 COMPOSITORS.md     →  Wayland compositors compared
📄 WIDGETS.md         →  Widget engines (Quickshell, EWW, etc.)
📄 MY_TOOLS.md        →  Every tool installed on this system
📄 AMBXST_GUIDE.md    →  Ambxst-specific instructions
📄 KNOWLEDGE_BASE.md  →  Linux learning resources
```
