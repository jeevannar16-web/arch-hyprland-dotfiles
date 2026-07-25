# 🖥️ Wayland Compositors — The Complete Guide

> **TL;DR:** A Wayland compositor is your display server + window manager rolled into one.
> On X11 you had Xorg handling displays and a separate WM (like i3 or bspwm). Under Wayland,
> the compositor does **everything** — drawing windows, handling input, compositing effects.

```
┌─────────────────────────────────────────────────────┐
│                   X11 WORLD                         │
│                                                     │
│  ┌──────────┐    ┌──────────┐    ┌──────────┐      │
│  │  Xorg    │───▶│  i3      │───▶│  Picom   │      │
│  │ (server) │    │  (WM)    │    │ (compsr) │      │
│  └──────────┘    └──────────┘    └──────────┘      │
│                                                     │
├─────────────────────────────────────────────────────┤
│                  WAYLAND WORLD                      │
│                                                     │
│  ┌──────────────────────────────────────┐           │
│  │           Compositor                 │           │
│  │  (display server + WM + effects)    │           │
│  │  Example: Hyprland, Sway, etc.      │           │
│  └──────────────────────────────────────┘           │
│                                                     │
└─────────────────────────────────────────────────────┘
```

> 📂 **Part of** [ARCHITECTURE.md](./ARCHITECTURE.md) — System architecture overview.

---

## 📖 Table of Contents

1. [Quick Comparison Table](#-quick-comparison-table)
2. [Decision Tree](#-decision-tree-which-compositor-should-i-pick)
3. [The Compositors](#-the-compositors)
   - [Hyprland](#-hyprland--current)
   - [Sway](#-sway)
   - [Niri](#-niri)
   - [River](#-river)
   - [Wayfire](#-wayfire)
   - [KWin](#-kwin)
   - [Mutter](#-mutter)
4. [Tiling vs Floating — Visual Guide](#-tiling-vs-floating--visual-guide)
5. [Common Concepts](#-common-concepts)
6. [Installation Tips](#-installation-tips-on-arch)

---

## 📊 Quick Comparison Table

| Feature | Hyprland ★ | Sway | Niri | River | Wayfire | KWin | Mutter |
|---|---|---|---|---|---|---|---|
| **Language** | C++ | C | Rust | Zig | C++ | C++ | C |
| **Layout** | Tiling | Tiling | Scrolling | Tiling | Floating | Floating | Floating |
| **i3 Compat** | Partial | ✅ Full | ❌ | ❌ | ❌ | ❌ | ❌ |
| **Animations** | ✅ Built-in | ❌ Manual | ✅ Built-in | ❌ | ✅ Built-in | ✅ Built-in | ✅ Built-in |
| **Blur/Effects** | ✅ Rich | ❌ | ❌ | ❌ | ✅ Rich | ✅ Rich | ✅ Moderate |
| **Stability** | Good | Rock Solid | Good | Good | Good | Rock Solid | Rock Solid |
| **Customizability** | 🔥 Max | 🟡 Medium | 🟡 Medium | 🟡 Medium | 🟢 High | 🔴 Low | 🔴 Low |
| **Resource Use** | Low-Med | Low | Low | Low | Medium | Medium-High | Medium-High |
| **Desktop Suite** | ❌ | ❌ | ❌ | ❌ | ❌ | KDE Plasma | GNOME |
| **Config Format** | Custom | i3-style | KDL | Custom | INI/WF-Shell | KWin Scripts | dconf/GNOME |
| **Best For** | Power users | i3 migrants | Novel layouts | Minimalists | Eye candy | KDE fans | Simplicity |

---

## 🌳 Decision Tree — Which Compositor Should I Pick?

```
                        START HERE
                            │
                            ▼
                  ┌─────────────────┐
                  │ Do you want a   │
                  │ full DE (apps,  │
                  │ settings, file  │
                  │ manager, etc.)? │
                  └────────┬────────┘
                     YES   │   NO
                      │    │    │
                      ▼    │    ▼
              ┌───────────┐│  ┌──────────────┐
              │ KDE Plasma││  │ Do you love  │
              │ (KWin)    ││  │ animations & │
              └───────────┘│  │ pretty eyes? │
                           │  └──────┬───────┘
                           │    YES  │  NO
                           │     │   │   │
                           │     ▼   │   ▼
                           │  ┌──────┐│ ┌────────────┐
                           │  │Are you││ │Coming from │
                           │  │coming ││ │i3/i3-gaps? │
                           │  │from   ││ └─────┬──────┘
                           │  │GNOME? ││  YES  │  NO
                           │  └──┬────┘│   │   │
                           │ YES │  NO │   ▼   ▼
                           │  │  │    │ ┌────────┐ ┌────────┐
                           │  ▼  │    │ │ SWAY   │ │ River  │
                           │┌────┐   │ │(★best) │ │(zen)   │
                           ││MUTT│   │ └────────┘ └────────┘
                           ││ER  │   │
                           │└────┘   │
                           │         ▼
                           │  ┌──────────────┐
                           │  │ Want unique   │
                           │  │ scrolling     │
                           │  │ layout?       │
                           │  └──────┬───────┘
                           │    YES  │  NO
                           │     │   │
                           │     ▼   ▼
                           │ ┌──────┐ ┌──────────┐
                           │ │NIRI  │ │HYPRLAND ★│
                           │ └──────┘ │(THIS ONE)│
                           │          └──────────┘
                           │
              ┌────────────┘
              ▼
     ┌───────────────┐
     │ Want wobbly   │
     │ windows &     │
     │ the cube?     │
     └───────┬───────┘
        YES  │  NO
         │   │   │
         ▼   │   ▼
   ┌───────┐ │ ┌─────────┐
   │WAYFIRE│ │ │(pick any│
   └───────┘ │ │ above)  │
             │ └─────────┘
             ▼
        ┌─────────┐
        │HYPRLAND │
        │★ (THIS) │
        └─────────┘
```

---

## 🎨 The Compositors

---

### 🌟 Hyprland ★ (Current)

> **Language:** C++ | **Layout:** Tiling | **Config:** Custom conf

**What it is:**
Hyprland is a dynamic tiling Wayland compositor built from the ground up for eye candy
**and** productivity. It supports blur, rounded corners, animated workspaces, window
shadows, and hundreds of config options — all without plugins.

**Why choose it:**
- Gorgeous animations and blur effects out of the box
- Extremely configurable (animations, gaps, rules, binds)
- Active development, large community
- Plugins for extra features (e.g., hyprlock, hyprpaper)
- Per-window rules for floating, opacity, size, monitor assignment

**Who it's for:**
Power users who want a beautiful, fast, and deeply customizable tiling environment
without compromise. If you want the "best of both worlds" — aesthetics + productivity.

**Visual vibe:**
```
 ┌────────────────────┬──────────────┐
 │                    │              │
 │    Browser         │   Terminal   │
 │    (focused)       │   (dimmed)   │
 │                    │              │
 ├────────────────────┤              │
 │                    ├──────────────┤
 │    Code Editor     │   Music      │
 │                    │   Player     │
 └────────────────────┴──────────────┘
     ↑ Gaps, rounded corners, blur, smooth animations
```

🔗 **Website:** https://hyprland.org

### 📊 Why Hyprland? — The User Psychology

Hyprland isn't the most stable compositor (Sway is). It isn't the most minimal (River is). But it's by far the **most popular** — and there's a reason.

```
┌──────────────────────────────────────────────────────────────────────────────┐
│                                                                              │
│            WHY HYPRLAND WON THE WAYLAND COMPOSITOR WAR                      │
│                                                                              │
│  Before Hyprland, tiling WMs looked like this:                              │
│                                                                              │
│  ┌────────────────────┬──────────────────┐                                  │
│  │                    │                   │                                  │
│  │   Browser          │   Terminal        │                                  │
│  │                    │                   │                                  │
│  ├────────────────────┤                   │                                  │
│  │                    ├───────────────────┤                                  │
│  │   Editor           │   Chat            │                                  │
│  │                    │                   │                                  │
│  └────────────────────┴───────────────────┘                                  │
│            ↑ Flat. No colors. Square corners. 1995 vibes.                   │
│                                                                              │
│  With Hyprland, the SAME layout looks like this:                           │
│                                                                              │
│  ┌────────────────────┬──────────────────┐                                  │
│  │  ░░░░░░░░░░░░░░░  │  ░░░░             │                                  │
│  │  ░░ Browser  ░░░░ │  ░░ Terminal ░░░  │  ← rounded corners              │
│  │  ░░ (focused)░░░░ │  ░░ (dimmed) ░░░  │  ← blur behind focused          │
│  │  ░░░░░░░░░░░░░░░  │  ░░░░░░░░░░░░░░   │  ← subtle shadows               │
│  ├────────────────────┤                   │                                  │
│  │  ░░░░░░░░░░░░░░░  ├───────────────────┤                                  │
│  │  ░░ Editor   ░░░  │  ░░ Music    ░░░  │  ← smooth animations            │
│  │  ░░░░░░░░░░░░░░░  │  ░░ Player   ░░░  │     when switching              │
│  └────────────────────┴───────────────────┘     workspaces                   │
│                                                                              │
│  Same productivity. Better experience. You look at your screen 8+ hours     │
│  a day — Hyprland makes those 8 hours visually pleasant.                    │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

**Why users choose Hyprland over Sway:**
| Factor | Sway | Hyprland |
|---|---|---|
| Animations | ❌ None | ✅ Smooth, configurable |
| Blur/Transparency | ❌ No | ✅ Yes |
| Rounded Corners | ❌ No | ✅ Yes |
| Config Language | C-like (i3) | Lua (modern, flexible) |
| Eye Candy | ❌ None | ✅ Maximum |
| Stability | ✅ Rock solid | ⚠️ Very good (improving) |
| Plugins | ❌ None | ✅ Growing ecosystem |

**Who uses Hyprland?**
- 🎨 r/unixporn contributors (Hyprland is 80% of posts)
- 💻 Developers who spend all day at their terminal
- 🎮 Gamers who want smooth animations + game performance
- 🏢 People who care about their desktop looking professional
- 🔄 Ex-i3/Sway users who wanted "the same thing but beautiful"

**The tradeoff:** Hyprland is newer than Sway. It gets more frequent breaking changes. Some niche XWayland apps have issues. But with 20K+ GitHub stars and a massive community, it's past the "experimental" phase — it's the default Wayland compositor for most people.

**One thing Hyprland users all say:**
> *"I tried Sway first. It was stable but boring. Hyprland made me excited to open my laptop again."*

---

### 🔷 Sway

> **Language:** C | **Layout:** Tiling | **Config:** i3-compatible

**What it is:**
Sway is a drop-in replacement for i3 that runs on Wayland. If you know i3, you already
know Sway. It's built by the creator of wlroots (the library most Wayland compositors use).

**Why choose it:**
- **Zero learning curve** if you use i3 — config syntax is identical
- Rock solid stability (battle-tested for years)
- Lightweight and minimal — no bloat
- Huge ecosystem of i3-compatible tools (i3status, i3blocks, etc.)
- The "default" tiling compositor — well documented

**Who it's for:**
i3 veterans who want a seamless migration to Wayland. Minimalists who value stability
over eye candy. If you just want your i3 config to work — Sway is the answer.

**Visual vibe:**
```
 ┌────────────────────┬──────────────┐
 │                    │              │
 │    Browser         │   Terminal   │
 │                    │              │
 │                    │              │
 ├────────────────────┤              │
 │                    ├──────────────┤
 │    Code Editor     │   Music      │
 │                    │              │
 └────────────────────┴──────────────┘
     ↑ Clean, no-frills tiling. Looks like i3. Because it is.
```

🔗 **Website:** https://swaywm.org

---

### 📜 Niri

> **Language:** Rust | **Layout:** Scrolling | **Config:** KDL

**What it is:**
Niri takes a completely different approach — windows scroll horizontally in an infinite
strip. Think of it like a phone's app switcher but for your desktop. Each window gets its
own column, and you scroll left/right to navigate.

**Why choose it:**
- **Unique scrolling layout** — nothing else works like this
- Built-in window animations
- No window overlap by design — every window is always visible
- Written in Rust — memory safe and fast
- Growing community and plugin ecosystem

**Who it's for:**
People who think traditional tiling or floating is boring. Multitaskers who want every
open window visible at once without alt-tabbing. Keyboard-driven users who like novelty.

**Visual vibe:**
```
  ◀──── scroll left ──── [focused] ──── scroll right ────▶

  ┌─────────┐ ┌─────────┐ ┌─────────┐ ┌─────────┐
  │ Window  │ │ Window  │ │ FOCUSED │ │ Window  │
  │   1     │ │   2     │ │   3     │ │   4     │
  │         │ │         │ │ ★       │ │         │
  └─────────┘ └─────────┘ └─────────┘ └─────────┘
     ↑ Infinite horizontal strip. Scroll to navigate.
```

🔗 **GitHub:** https://github.com/YaLTeR/niri

---

### 🏞️ River

> **Language:** Zig | **Layout:** Tiling | **Config:** Custom

**What it is:**
River is a minimal, hackable tiling compositor inspired by dwm. It gives you the basics
and gets out of your way. The config is written as a compiled program (in Zig), so you
get type safety and zero runtime cost.

**Why choose it:**
- Extremely minimal — tiny codebase, fast
- Config is a Zig program = compile-time guarantees
- Clean, no-nonsense design philosophy
- Customizable layout system
- Low resource usage

**Who it's for:**
Minimalists who want a clean, fast tiling compositor without unnecessary features.
Developers who enjoy the Zig ecosystem. If dwm vibes appeal to you on Wayland.

**Visual vibe:**
```
 ┌────────────────────────────────────┐
 │            Main Window             │
 │                                    │
 │                                    │
 ├───────────────┬────────────────────┤
 │    Panel      │    Small Window    │
 └───────────────┴────────────────────┘
     ↑ Clean, simple, no decorations. Pure function.
```

🔗 **GitHub:** https://github.com/riverwm/river

---

### 🔥 Wayfire

> **Language:** C++ | **Layout:** Floating | **Config:** INI / Wayfire Config Manager

**What it is:**
Wayfire is a 3D Wayland compositor inspired by Compiz. Yes — **wobbly windows**, the
**desktop cube**, expo zoom, scale plugins — all the classic eye candy lives here.
It's built on wlroots like Sway.

**Why choose it:**
- **Wobbly windows** (yes, they're back!)
- Desktop cube workspace switching
- Compiz-style expo and scale plugins
- Heavily plugin-based — add/remove what you want
- Actually usable for daily driving despite the effects

**Who it's for:**
Nostalgic Compiz users. People who want their desktop to be fun. Anyone who thinks
"productivity" and "wobbly windows" aren't mutually exclusive.

**Visual vibe:**
```
 ┌──────────────────────────────┐
 │  🟦 🟦 🟦  ← cube faces    │
 │     ┌──────────────────┐    │
 │     │   ~wobbly~       │    │
 │     │   ~window~       │    │
 │     └──────────────────┘    │
 │  💫 sparkle effects 💫      │
 └──────────────────────────────┘
     ↑ It wobbles. It cubes. It sparkles. It's fun.
```

🔗 **Website:** https://wayfire.org

---

### 🐧 KWin

> **Language:** C++ | **Layout:** Floating (tiling optional) | **Config:** System Settings / KWin Scripts

**What it is:**
KWin is KDE Plasma's compositor. It comes as part of the full KDE desktop suite —
file manager, settings, widgets, notifications, everything. On Wayland, KWin is one
of the most mature and stable compositors available.

**Why choose it:**
- Comes with **KDE Plasma** — a complete desktop environment
- Rock solid, enterprise-grade stability
- Huge feature set: window rules, virtual desktops, compositing effects
- Excellent hardware compatibility
- KWin Scripts for custom behaviors

**Who it's for:**
People who want a full desktop environment without tinkering. KDE Plasma users.
Anyone who wants "it just works" with a GUI for every setting.

**Visual vibe:**
```
 ┌────────────────────────────────────────┐
 │  ┌─Panel──────────────────────────┐   │
 │  │ App Launcher │ Clock │ System  │   │
 │  ├────────────────────────────────┤   │
 │  │                                │   │
 │  │   Window  │  Window            │   │
 │  │           │                    │   │
 │  │           ├────────────────────┤   │
 │  │           │  Window            │   │
 │  └────────────────────────────────┘   │
 │  ┌─Panel (Task Manager)──────────┐   │
 └────────────────────────────────────────┘
     ↑ Full desktop: panels, widgets, file manager, the works.
```

🔗 **Website:** https://kde.org/plasma-desktop

---

### 🪟 Mutter

> **Language:** C | **Layout:** Floating | **Config:** dconf / GNOME Settings

**What it is:**
Mutter is GNOME's compositor. Like KWin, it's part of a full desktop environment.
GNOME focuses on simplicity — minimal config, sensible defaults, and a polished
out-of-box experience.

**Why choose it:**
- **Simplest** option — zero config required
- GNOME ecosystem (Extensions, GNOME Settings, Files, etc.)
- Good accessibility features
- Auto-tiling available via extensions (Forge, Pop Shell)
- Stable and polished

**Who it's for:**
People who don't want to configure anything. GNOME users. Beginners who just want a
working desktop. If you've never used a WM before and want training wheels that work.

**Visual vibe:**
```
 ┌────────────────────────────────────────┐
 │                                        │
 │   ┌─────────────────────┐              │
 │   │                     │   Activities │
 │   │     Application     │              │
 │   │                     │              │
 │   └─────────────────────┘              │
 │                                        │
 │            No panels visible           │
 │          (hot corner to reveal)        │
 └────────────────────────────────────────┘
     ↑ Clean, simple, opinionated. GNOME does it "their way."
```

🔗 **Website:** https://gnome.org

---

## 🔄 Tiling vs Floating — Visual Guide

```
╔═══════════════════════════════════════════════════════════════════╗
║                      TILING COMPOSITORS                          ║
║                                                                  ║
║  Windows are automatically arranged in non-overlapping tiles.    ║
║  You never "place" a window — the layout does it for you.        ║
║                                                                  ║
║  ┌──────────────────┬─────────────────┐                          ║
║  │                  │                 │                          ║
║  │   Window A       │   Window B      │                          ║
║  │   (50% width)    │   (50% width)   │                          ║
║  │                  │                 │                          ║
║  ├──────────────────┴─────────────────┤                          ║
║  │                                    │                          ║
║  │          Window C (100% width)     │                          ║
║  │                                    │                          ║
║  └────────────────────────────────────┘                          ║
║                                                                  ║
║  COMPOSITORS: Hyprland ★, Sway, Niri (scroll), River            ║
╚═══════════════════════════════════════════════════════════════════╝

╔═══════════════════════════════════════════════════════════════════╗
║                     FLOATING COMPOSITORS                         ║
║                                                                  ║
║  Windows are placed freely and can overlap. Like Windows/macOS.  ║
║  You drag, resize, and place windows manually (or via rules).    ║
║                                                                  ║
║  ┌───────────────────┐                                           ║
║  │   Window A        │  ┌──────────────────┐                    ║
║  │   (free position) │  │   Window B       │                    ║
║  │                   │  │   (overlaps A!)  │                    ║
║  └───────────┬───────┘  └──────────────────┘                    ║
║              │                                                   ║
║         ┌────┴──────────────────┐                                ║
║         │   Window C            │                                ║
║         │   (partially hidden)  │                                ║
║         └───────────────────────┘                                ║
║                                                                  ║
║  COMPOSITORS: Wayfire, KWin, Mutter                              ║
╚═══════════════════════════════════════════════════════════════════╝
```

---

## 📚 Common Concepts

### What is "wlroots"?

Most Wayland compositors (Hyprland, Sway, Wayfire, River, Niri) are built on
**wlroots** — a C library that provides the boring plumbing: input handling,
output management, buffer allocation, etc. Think of it like Xorg's `libX11` but
for Wayland.

```
┌─────────────────────────────────┐
│      Your Compositor            │
├─────────────────────────────────┤
│         wlroots                 │  ← shared foundation
├─────────────────────────────────┤
│         Linux Kernel (DRM)      │
└─────────────────────────────────┘
```

> **KWin** and **Mutter** do **NOT** use wlroots — they have their own display stacks.

### What is "wlr-scene"?

Hyprland recently adopted `wlr-scene`, a wlroots scene graph API that lets compositors
describe their layout declaratively instead of manually rendering every frame. It's
faster and simpler.

### Config Formats

| Compositor | Config Format | Config Location |
|---|---|---|
| Hyprland | `hyprland.conf` | `~/.config/hypr/` |
| Sway | `config` (i3 syntax) | `~/.config/sway/` |
| Niri | KDL | `~/.config/niri/` |
| River | Zig program | `~config/river/` |
| Wayfire | INI | `~/.config/wayfire.ini` |
| KWin | KDE System Settings | GUI-based |
| Mutter | dconf / GNOME Settings | GUI-based |

---

## ⚙️ Installation Tips on Arch

```bash
# Hyprland
sudo pacman -S hyprland

# Sway
sudo pacman -S sway

# Niri
sudo pacman -S niri

# River (AUR)
yay -S river

# Wayfire (AUR)
yay -S wayfire wf-shell wcm

# KDE Plasma (KWin) — full DE
sudo pacman -S plasma-desktop

# GNOME (Mutter) — full DE
sudo pacman -S gnome
```

> **Common dependencies** (most compositors need these):
> ```bash
> sudo pacman -S xdg-desktop-portal xdg-desktop-portal-wlr
> ```
>
> For Hyprland specifically:
> ```bash
> sudo pacman -S xdg-desktop-portal-hyprland
> ```

---

## 🗂️ Navigation

| Guide | Description |
|---|---|
| [ARCHITECTURE.md](./ARCHITECTURE.md) | System architecture overview |
| [SETUP_GUIDE.md](./SETUP_GUIDE.md) | Fresh install walkthrough |
| [KNOWLEDGE_BASE.md](./KNOWLEDGE_BASE.md) | Tips, tricks, and troubleshooting |
| [MY_TOOLS.md](./MY_TOOLS.md) | Your system inventory — everything installed |
| [KEYBINDS.md](./KEYBINDS.md) | All keyboard shortcuts |

---

> 📌 **This guide is part of [arch-hyprland-dotfiles](../README.md).**
> Last updated: July 2026
