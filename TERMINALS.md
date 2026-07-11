# 🖥️ Terminal Emulators on Wayland

> A beginner-friendly guide to picking and configuring a terminal emulator on a Linux/Wayland setup (Hyprland).

---

## 📖 Table of Contents

- [Why Does It Matter?](#-why-does-it-matter)
- [The Lineup](#-the-lineup)
  - [1. Kitty](#1--kitty)
  - [2. Alacritty](#2--alacritty)
  - [3. WezTerm](#3--wezterm)
  - [4. Ghostty](#4--ghostty)
  - [5. Foot](#5--foot)
- [Comparison Table](#-comparison-table)
- [Quick Decision Flowchart](#-quick-decision-flowchart)
- [Installation (Arch Linux)](#-installation-arch-linux)
- [Tips](#-tips)

---

## 🤔 Why Does It Matter?

Your terminal emulator is the **window** through which you talk to the
system.  It affects:

```
┌─────────────────────────────────────────────────┐
│              Terminal Emulator                    │
│                                                  │
│  ✦ Speed      — How fast does text scroll?       │
│  ✦ Rendering  — Do fonts look crisp?              │
│  ✦ Config     — Can you tweak every pixel?        │
│  ✦ Features   — Tabs? Splits? Image display?     │
│  ✦ Footprint  — How much RAM / CPU does it eat?  │
└─────────────────────────────────────────────────┘
         │
         ▼
┌─────────────────────────────────────────────────┐
│  On Wayland, you also want:                      │
│  ✦ Native Wayland support (not XWayland)         │
│  ✦ Proper fractional scaling                     │
│  ✦ Clipboard / primary selection support          │
│  ✦ Compatibility with Wayland compositors        │
└─────────────────────────────────────────────────┘
```

---

## 📋 The Lineup

---

### 1. ⭐ Kitty

> **The feature-rich, GPU-powered workhorse.**

| Detail | Value |
|---|---|
| **Website** | <https://sw.kovidgoyal.net/kitty> |
| **GPU Accelerated** | ✅ Yes (OpenGL) |
| **Config Format** | `kitty.conf` (simple key-value) |
| **Tabs / Splits** | ✅ Built-in tabs & splits |
| **Image Display** | ✅ Yes (via kitten protocol) |
| **Wayland Native** | ✅ Yes |
| **Multiplexer** | Built-in tabs/splits replace tmux for many |

#### 🤷 What is it?

Kitty is a fast, highly configurable, GPU-based terminal emulator
written in C and Python.  It was created by Kovid Goyal (author of
*Calibre*).

#### 🎯 Why use it?

- Extremely **fast** rendering via GPU.
- **Tabs and splits** built-in — no tmux needed (unless you want it).
- **Image previews** in the terminal (`icat` kitten).
- Massive configuration surface — almost everything is tunable.
- Rich ecosystem of **kittens** (plugins/commands).

#### 📦 When to pick Kitty

- You want an all-in-one terminal with tabs, splits, and image support.
- You like fine-grained control over every aspect.
- You are on Hyprland and want a battle-tested, well-supported terminal.

#### 🔗 References

- <https://sw.kovidgoyal.net/kitty/overview/>
- <https://sw.kovidgoyal.net/kitty/conf/>
- <https://sw.kovidgoyal.net/kitty/kittens/overview/>

---

### 📊 Why Kitty? — The User Psychology

Kitty dominates the Hyprland community for one reason: **it does everything without asking you to install tmux.**

```
┌──────────────────────────────────────────────────────────────────────────────┐
│                                                                              │
│            THE PROBLEM WITH "MINIMAL" TERMINALS                              │
│                                                                              │
│  Alacritty is fast. WezTerm is clever. Foot is tiny.                        │
│  But NONE of them have tabs and splits built in.                            │
│                                                                              │
│  So what happens? You install tmux. You learn tmux keybinds.                │
│  You configure tmux status bar. You fight with tmux clipboard.              │
│  Suddenly you're maintaining TWO config files (terminal + tmux)              │
│  for something that should just work.                                       │
│                                                                              │
│            WHAT KITTY DOES DIFFERENT                                        │
│                                                                              │
│  Kitty has tabs and splits built in. Not as a plugin. Not as an add-on.     │
│  Built in. Press Ctrl+Shift+Enter → new split. Ctrl+Shift+T → new tab.     │
│  Ctrl+Shift+] → next window. That's it.                                     │
│                                                                              │
│  And then there's the image support.                                        │
│  "kitty +kitten icat image.png" → image renders directly in your terminal.   │
│  No hacks. No Sixel compatibility. Just works.                              │
│                                                                              │
│  On Hyprland specifically, Kitty is the most tested and stable terminal.    │
│  It handles animated GIFs, remote SSH with image support,                   │
│  and its font rendering is some of the best in the Linux ecosystem.          │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

**Who actually uses Kitty?**
- 🖥️ Hyprland users (Kitty is the #1 terminal in the Hyprland ecosystem)
- 🐍 Developers who need image previews (plots, screenshots, diagrams)
- 🔧 People who want tabs/splits without learning tmux
- 🎨 Users who care about font rendering and terminal aesthetics

**The tradeoff:** Kitty uses more RAM than Foot or Alacritty (~50MB vs ~10MB). It's written partly in Python (kittens) which can feel slower for some operations. But for 99% of daily use, you won't notice.

**One thing Kitty users all say:**
> *"I kept Alacritty + tmux for 2 years. Switched to Kitty in an afternoon. Never looked back."*

---

### 2. Alacritty

> **The minimal, blazing-fast GPU terminal.**

| Detail | Value |
|---|---|
| **Website** | <https://alacritty.org> |
| **GPU Accelerated** | ✅ Yes (OpenGL / Vulkan / Metal) |
| **Config Format** | `alacritty.toml` (was YAML, now TOML) |
| **Tabs / Splits** | ❌ No — use tmux/zellij |
| **Image Display** | ❌ No |
| **Wayland Native** | ✅ Yes |
| **Multiplexer** | None — pair with tmux |

#### 🤷 What is it?

Alacritty is a GPU-accelerated terminal emulator focused on **speed**
and **simplicity**.  Written in Rust.  No tabs, no splits, no frills.

#### 🎯 Why use it?

- One of the **fastest** terminals available — minimal latency.
- Dead-simple TOML config file.
- Excellent font rendering.
- Very low resource usage.

#### 📦 When to pick Alacritty

- You already use tmux/zellij and don't need built-in multiplexing.
- You value raw speed and minimalism above all else.
- You want a config file that is easy to understand and version-control.

#### 🔗 References

- <https://alacritty.org/user-manual.html>
- <https://github.com/alacritty/alacritty/blob/master/extra/man/alacritty.5.scd>

---

### 3. WezTerm

> **The Lua-powered, multiplexer-in-a-terminal.**

| Detail | Value |
|---|---|
| **Website** | <https://wezfurlong.org/wezterm> |
| **GPU Accelerated** | ✅ Yes (OpenGL) |
| **Config Format** | `wezterm.lua` (Lua scripting) |
| **Tabs / Splits** | ✅ Built-in tabs, splits, panes |
| **Image Display** | ✅ Yes |
| **Wayland Native** | ✅ Yes |
| **Multiplexer** | ✅ Built-in (replaces tmux) |

#### 🤷 What is it?

WezTerm is a GPU-accelerated terminal emulator and multiplexer written
in Rust with a **Lua-based configuration** system that allows runtime
scripting and dynamic behavior.

#### 🎯 Why use it?

- **Full Lua scripting** — your config is a program, not a static file.
- Built-in **multiplexer** with tabs, panes, and workspaces.
- Supports **image display** natively.
- Can do things like dynamic font switching, conditional rules per host, etc.

#### 📦 When to pick WezTerm

- You want **maximum configurability** via a real programming language.
- You want a built-in multiplexer without tmux.
- You like the idea of your terminal config being a Lua script.

#### 🔗 References

- <https://wezfurlong.org/wezterm/index.html>
- <https://wezfurlong.org/wezterm/config/lua/config/index.html>
- <https://wezfurlong.org/wezterm/config/multiplexers.html>

---

### 4. Ghostty

> **The new kid — native UI, GPU, beautiful defaults.**

| Detail | Value |
|---|---|
| **Website** | <https://ghostty.org> |
| **GPU Accelerated** | ✅ Yes |
| **Config Format** | `ghostty/config` (simple key-value) |
| **Tabs / Splits** | ✅ Built-in tabs & splits |
| **Image Display** | ✅ Yes (via kitty protocol) |
| **Wayland Native** | ✅ Yes |
| **Multiplexer** | Built-in tabs/splits |

#### 🤷 What is it?

Ghostty is a modern terminal emulator by Mitchell Hashimoto (HashiCorp
founder).  It uses **native platform UI** (no custom widget toolkit) and
aims for speed, correctness, and beautiful defaults.

#### 🎯 Why use it?

- **Native UI** — looks and feels like a proper desktop app.
- Excellent **performance** with GPU acceleration.
- Supports the **kitty image protocol**.
- Clean, sensible defaults with a simple config file.

#### 📦 When to pick Ghostty

- You want something **new and polished** out of the box.
- You value native look-and-feel over extreme configurability.
- You want image support, tabs, and splits without much setup.

#### 🔗 References

- <https://ghostty.org/docs>
- <https://ghostty.org/docs/config>
- <https://github.com/ghostty-org/ghostty>

---

### 5. Foot

> **The lightweight, Wayland-native speed demon.**

| Detail | Value |
|---|---|
| **Website** | <https://codeberg.org/dnkl/foot> |
| **GPU Accelerated** | ✅ Yes (Wayland-native rendering) |
| **Config Format** | `foot.ini` (INI format) |
| **Tabs / Splits** | ❌ No — use tmux/zellij |
| **Image Display** | ❌ No |
| **Wayland Native** | ✅ Yes (designed for Wayland first) |
| **Multiplexer** | None — pair with tmux |

#### 🤷 What is it?

Foot is a **Wayland-native** terminal emulator designed to be small,
fast, and resource-friendly.  Written in C.  It is often the default
terminal in Wayland-focused distros.

#### 🎯 Why use it?

- **Smallest footprint** — very low RAM and CPU usage.
- Built specifically for **Wayland** (not a port from X11).
- Fast startup, fast rendering.
- Simple, clean INI config.

#### 📦 When to pick Foot

- You want the **lightest** terminal possible on Wayland.
- You need a terminal for a low-resource machine or VM.
- You pair it with tmux/zellij and don't need extra features.

#### 🔗 References

- <https://codeberg.org/dnkl/foot/wiki>
- <https://codeberg.org/dnkl/foot/raw/branch/master/foot.ini.5.scd>

---

## 📊 Comparison Table

```
┌────────────┬────────┬────────┬──────────┬────────┬────────┬──────────┐
│            │  GPU   │ Tabs & │  Image   │ Config │ Native │  RAM     │
│  Terminal  │ Render │ Splits │ Display  │ Format │ Wayland│  Usage   │
├────────────┼────────┼────────┼──────────┼────────┼────────┼──────────┤
│ ⭐ Kitty   │   ✅   │   ✅   │    ✅    │  .conf │   ✅   │  Medium  │
├────────────┼────────┼────────┼──────────┼────────┼────────┼──────────┤
│ Alacritty  │   ✅   │   ❌   │    ❌    │  .toml │   ✅   │   Low    │
├────────────┼────────┼────────┼──────────┼────────┼────────┼──────────┤
│ WezTerm    │   ✅   │   ✅   │    ✅    │   .lua │   ✅   │  Medium  │
├────────────┼────────┼────────┼──────────┼────────┼────────┼──────────┤
│ Ghostty    │   ✅   │   ✅   │    ✅    │  plain │   ✅   │   Low    │
├────────────┼────────┼────────┼──────────┼────────┼────────┼──────────┤
│ Foot       │   ✅   │   ❌   │    ❌    │  .ini  │   ✅   │   Low    │
└────────────┴────────┴────────┴──────────┴────────┴────────┴──────────┘
```

---

## 🌳 Quick Decision Flowchart

```
  Do you need built-in tabs/splits?
  │
  ├─ YES ─► Do you want Lua scripting / max config?
  │          │
  │          ├─ YES ─► 🟢 WezTerm
  │          │
  │          └─ NO  ─► Do you want native UI / polish?
  │                     │
  │                     ├─ YES ─► 🟢 Ghostty
  │                     │
  │                     └─ NO  ─► 🟢 Kitty
  │
  └─ NO ──► Do you need images / maximum features?
             │
             ├─ YES ─► 🟢 Kitty (or WezTerm)
             │
             └─ NO  ─► Want absolute minimal footprint?
                        │
                        ├─ YES ─► 🟢 Foot
                        │
                        └─ NO  ─► 🟢 Alacritty
```

---

## 📦 Installation (Arch Linux)

```bash
# Kitty
sudo pacman -S kitty

# Alacritty
sudo pacman -S alacritty

# WezTerm
# Not in official repos — use AUR
yay -S wezterm-bin

# Ghostty
# Not in official repos — use AUR or build from source
yay -S ghostty

# Foot
sudo pacman -S foot
```

After installing, set your default terminal in Hyprland:

```hyprland
# In hyprland.conf
$term = kitty          # or alacritty / wezterm / ghostty / foot
bind = $mainMod, Return, exec, $term
```

---

## 💡 Tips

1. **Pair with tmux/zellij** — Even if your terminal has tabs, a
   terminal multiplexer gives you portable sessions.

2. **Font matters** — Use a good Nerd Font for icons and ligatures:
   ```
   # Example: JetBrains Mono Nerd Font
   sudo pacman -S ttf-jetbrains-mono-nerd
   ```

3. **Opacity & Blur** — On Hyprland you can add window rules for
   transparency:
   ```hyprland
   windowrulev2 = opacity 0.9 0.9, class:^(kitty)$
   ```

4. **Try before you commit** — Install a couple, use each for a week,
   then pick your favourite.

---

## 🔗 Related

- See [ARCHITECTURE.md](./ARCHITECTURE.md) for how the terminal fits
  into the overall system stack.
- See [SETUP_GUIDE.md](./SETUP_GUIDE.md) for initial system setup.
- See [KEYBINDS.md](./KEYBINDS.md) for terminal-related keybindings.

---

> **TL;DR** — For most people on Hyprland, **Kitty** is the safe default.
> If you want minimalism, try **Alacritty** or **Foot**.  If you want
> Lua-powered configurability, try **WezTerm**.  If you want something
> fresh and polished, try **Ghostty**.
