# 🔍 App Launchers — Complete Guide

> Your keyboard-driven Start menu. Press a shortcut, type, launch. One second.
> Tools marked with ★ are the ones this dotfiles repo uses.

---

## 📖 How to Read This Guide

Each launcher follows the same structure:

| Field | Meaning |
|---|---|
| **What** | What the launcher is |
| **Why** | Why you'd pick it |
| **When** | When to reach for it |
| **Ref** | Official documentation link |

```
┌──────────────────────────────────────────────────────────────┐
│                                                              │
│  HOW A LAUNCHER WORKS:                                      │
│                                                              │
│  1. You press Super+D (or whatever shortcut)                │
│  2. A text input appears on screen                           │
│  3. You type "fire" (partial name)                          │
│  4. It shows matching apps:                                  │
│                                                              │
│     ┌──────────────────────────┐                            │
│     │  🔍 fire█                │  ← your input              │
│     ├──────────────────────────┤                            │
│     │  🌐 Firefox              │  ← match 1 (selected)      │
│     │  📧 Thunderbird          │  ← match 2                 │
│     │  🔥 Firejail             │  ← match 3                 │
│     └──────────────────────────┘                            │
│                                                              │
│  5. Press Enter → opens Firefox                              │
│                                                              │
│  Total time: ~1 second. Way faster than mouse navigation.  │
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

Every launcher lives at the same layer in the system stack:

```
┌──────────────────────────────────────────────────────────┐
│  🧑 YOU (Keyboard)                                        │
└──────────────────────┬───────────────────────────────────┘
                       │  Super+R
                       ▼
┌──────────────────────────────────────────────────────────┐
│  🔍 LAUNCHER (Fuzzel / Rofi / Wofi / Tofi / Anyrun)     │
│     "Type app name → Enter → Done"                       │
└──────────────────────┬───────────────────────────────────┘
                       │  runs
                       ▼
┌──────────────────────────────────────────────────────────┐
│  📱 APP (Browser / Terminal / Files / Editor / ...)      │
└──────────────────────────────────────────────────────────┘
```

> 📖 [README.md](../README.md) — [Architecture section](#architecture) for the full stack
> 📖 [MY_TOOLS.md](MY_TOOLS.md) — everything installed on your system
> 📖 [KNOWLEDGE_BASE.md](KNOWLEDGE_BASE.md) — full system deep-dive

---

## 1. 🔍 Fuzzel ★ — Your Current Launcher

| | |
|---|---|
| **What** | A Wayland-native application launcher. dmenu-style — type to filter, Enter to launch. Icons via font glyphs. |
| **Why** | Pure Wayland (no X11 dependency). Blazing fast. Dead simple config. Clean default look. |
| **When** | When you want a fast, simple, no-nonsense launcher that "just works" on Wayland. |
| **Config** | `~/.config/fuzzel/fuzzel.ini` |
| **Ref** | https://codeberg.org/dnkl/fuzzel |

```
  Fuzzel in action:

  ┌──────────────────────────────────────────────────────────┐
  │                                                          │
  │         ┌──────────────────────────┐                    │
  │         │  🔍 term█                │                    │
  │         ├──────────────────────────┤                    │
  │         │  🖥️ kitty                │                    │
  │         │  📟 foot                 │                    │
  │         │  ⚡ alacritty            │                    │
  │         └──────────────────────────┘                    │
  │                                                          │
  │  Simple. Clean. Fast. No extra features needed.          │
  │                                                          │
  └──────────────────────────────────────────────────────────┘
```

**Key features:**
- 🎨 Icon support via `nerd-fonts` or `emoji-fonts` (configurable icon font)
- 🔤 Fuzzy matching — type partial names, it figures it out
- 📐 Configurable window width, padding, lines visible
- 🖼️ `fuzzel` also has a built-in wallpaper picker mode (`fuzzelimg`)
- ⚡ Instant startup (<50ms)

**Basic config example:**
```ini
# ~/.config/fuzzel/fuzzel.ini
[main]
font=monospace:size=12
dpi-aware=auto

[colors]
background=1e1e2eee
text=cdd6f4ff
match=f38ba8ff
selection=45475aff
selection-text=cdd6f4ff

[border]
width=2
radius=6
```

**Install:**
```bash
sudo pacman -S fuzzel
```

**Bind in Hyprland:**
```lua
-- ~/.config/hypr/custom/keybinds.lua
hl.bind("SUPER+R", hl.dsp.exec_cmd("fuzzel"), {description = "App Launcher"} )
```

### 📊 Why Fuzzel? — The User Psychology

Fuzzel is the "default Wayland launcher" for a reason: **it's dmenu for Wayland, but better.**

```
┌──────────────────────────────────────────────────────────────────────────────┐
│                                                                              │
│  THE LAUNCHER DILEMMA:                                                       │
│                                                                              │
│  Rofi is powerful but runs through XWayland (extra overhead).               │
│  Wofi needs GTK libraries. Tofi has no icons. Anyrun needs Rust.            │
│                                                                              │
│  Fuzzel is:                                                                  │
│  ✅ Pure Wayland (no XWayland)                                              │
│  ✅ Minimal dependencies (just wayland + fontconfig)                        │
│  ✅ Has icons (via font glyphs)                                             │
│  ✅ Blazing fast (<50ms startup)                                            │
│  ✅ Simple INI config (no CSS, no rasi, no ron)                             │
│                                                                              │
│  It's the "Goldilocks" launcher — not too minimal (icons work),             │
│  not too complex (no plugin system), just right.                            │
│                                                                              │
│  Most people who try Fuzzel never switch. It does one thing (launch apps)   │
│  and does it perfectly.                                                     │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

**Why users choose Fuzzel over Rofi:**
| Factor | Rofi | Fuzzel |
|---|---|---|
| Wayland Native | ❌ XWayland | ✅ Pure Wayland |
| Startup Speed | ~100ms | ~40ms |
| Config Complexity | CSS (.rasi) | Simple INI |
| Dependencies | GTK-heavy | Minimal |
| Icon Support | ✅ Full | ✅ Font glyphs |
| Multiple Modes | ✅ Yes | ❌ Apps only |

**Who uses Fuzzel?** Hyprland users who want a fast, native launcher without the complexity of Rofi. People coming from dmenu on X11. Anyone who values startup speed and simplicity.

**One thing Fuzzel users say:**
> *"I used Rofi for years. Switched to Fuzzel when I moved to Wayland. I don't miss Rofi at all."*

---

## 2. 🌟 Rofi — Feature-Rich Swiss Army Knife

| | |
|---|---|
| **What** | The most feature-rich launcher on Linux. App launcher, window switcher, file browser, SSH launcher, password manager — all in one. |
| **Why** | Insanely customizable. Hundreds of themes. Custom modes (write your own). Huge community. Works on X11 and Wayland (via XWayland). |
| **When** | When you want maximum flexibility — multiple modes, heavy theming, or custom workflows. |
| **Config** | `~/.config/rofi/config.rasi` |
| **Ref** | https://github.com/davatorium/rofi |

```
  Rofi modes:

  App Launcher:                    Window Switcher:
  ┌──────────────────────────┐    ┌──────────────────────────┐
  │  🔍 fire█                │    │  🔍 █                     │
  ├──────────────────────────┤    ├──────────────────────────┤
  │  🌐 Firefox              │    │  🪟 Terminal — fish       │
  │  📧 Thunderbird          │    │  🪟 Browser — Google      │
  └──────────────────────────┘    │  🪟 Files — Dolphin       │
                                  └──────────────────────────┘

  SSH Launcher:                   File Browser:
  ┌──────────────────────────┐    ┌──────────────────────────┐
  │  🔍 server█              │    │  🔍 ~/Doc█                │
  ├──────────────────────────┤    ├──────────────────────────┤
  │  🖥️ server1.example.com  │    │  📁 Documents             │
  │  🖥️ server2.example.com  │    │  📄 document.pdf         │
  └──────────────────────────┘    └──────────────────────────┘
```

**Key features:**
- 🎭 **Multiple modes** — `drun` (apps), `window` (switch windows), `ssh`, `filebrowser`, `run` (raw command)
- 🎨 **Theming** — full CSS-like styling (`.rasi` files). Hundreds of community themes.
- 🔧 **Custom modes** — write plugins in any language (scripts output matching lines)
- 📋 **Clipboard history integration** — pipe `cliphist` into rofi
- 🖥️ **XWayland fallback** — runs on Wayland through XWayland (not native, but works)

**Basic config example:**
```css
/* ~/.config/rofi/config.rasi */
configuration {
    modi: "drun,window,ssh,filebrowser";
    show-icons: true;
    icon-theme: "Papirus";
}

* {
    bg:     #1e1e2eee;
    fg:     #cdd6f4ff;
    accent: #f38ba8ff;
}

window {
    width: 40%;
    border: 2px;
    border-color: @accent;
    border-radius: 12px;
}
```

**Install:**
```bash
sudo pacman -S rofi
```

**Bind in Hyprland:**
```lua
hl.bind("SUPER+R", hl.dsp.exec_cmd("rofi -show drun"), {description = "App Launcher (Rofi)"} )
```

> ⚠️ Rofi is **not** Wayland-native — it runs via XWayland. It works fine, but Fuzzel/Wofi/Tofi are true Wayland apps.

---

## 3. 📋 Wofi — GTK Wayland Launcher

| | |
|---|---|
| **What** | A Wayland-native GTK launcher. Looks and feels like Rofi but built specifically for Wayland from the start. |
| **Why** | GTK-based — styles with standard CSS. Wayland-native (no XWayland). Simple config. Good middle ground between Fuzzel's minimalism and Rofi's power. |
| **When** | When you want GTK styling (matches GTK apps) and Wayland-native performance. |
| **Config** | `~/.config/wofi/config` + `~/.config/wofi/style.css` |
| **Ref** | https://hg.sr.ht/~scoopta/wofi |

```
  Wofi:

  ┌──────────────────────────────────────────────────────────┐
  │                                                          │
  │         ┌──────────────────────────┐                    │
  │         │  🔍 fire█                │                    │
  │         ├──────────────────────────┤                    │
  │         │  🌐 Firefox              │                    │
  │         │  📧 Thunderbird          │                    │
  │         └──────────────────────────┘                    │
  │                                                          │
  │  GTK-styled. Wayland-native.                            │
  │  Looks like a GNOME app — because it IS one (GTK).     │
  │                                                          │
  └──────────────────────────────────────────────────────────┘
```

**Key features:**
- 🎨 **GTK CSS styling** — standard `style.css` (like GNOME apps)
- 🖥️ **Wayland-native** — no XWayland needed
- 📋 **Modes** — `drun` (apps), `run` (commands), `window` (switch)
- 🖼️ **Show icons** — app icons built-in
- 🔄 **Dynamic mode** — show matching results as you type (like dmenu)

**Basic config example:**
```ini
# ~/.config/wofi/config
width=600
height=400
show=drun
prompt=Search...
allow_markup=true
```

```css
/* ~/.config/wofi/style.css */
window {
    background-color: #1e1e2e;
    border-radius: 12px;
    border: 2px solid #f38ba8;
}

#input {
    color: #cdd6f4;
    padding: 8px;
    font-size: 14px;
}

#inner-box {
    padding: 8px;
}

#outer-box {
    padding: 8px;
}

entry {
    padding: 4px;
    color: #cdd6f4;
}

entry:selected {
    background-color: #45475a;
    border-radius: 6px;
}
```

**Install:**
```bash
sudo pacman -S wofi
```

**Bind in Hyprland:**
```lua
hl.bind("SUPER+R", hl.dsp.exec_cmd("wofi --show drun"), {description = "App Launcher (Wofi)"} )
```

---

## 4. 🎯 Tofi — Minimal, Maximum Speed

| | |
|---|---|
| **What** | An extremely minimal launcher. No icons, no modes, no themes — just text input and matching. The fastest option. |
| **Why** | The fastest launcher available. Tiny binary. Almost zero config. Pure speed, zero bloat. |
| **When** | When you want the absolute lightest launcher. No frills, just function. Perfect for minimal setups. |
| **Config** | `~/.config/tofi/config` |
| **Ref** | https://github.com/philj56/tofi |

```
  Tofi:

  ┌──────────────────────────────────────────────────────────┐
  │                                                          │
  │         ┌──────────────────────────┐                    │
  │         │  fire█                   │  ← no icon,        │
  │         ├──────────────────────────┤    just text        │
  │         │  qutebrowser              │                     │
  │         │  thunderbird             │                     │
  │         └──────────────────────────┘                    │
  │                                                          │
  │  No icons. No theme engine. Just text matching.          │
  │  The absolute fastest option.                            │
  │                                                          │
  └──────────────────────────────────────────────────────────┘
```

**Key features:**
- ⚡ **Fastest startup** — fastest of all launchers listed here
- 🪶 **Smallest binary** — almost no dependencies
- 📝 **Plain text config** — tiny config file
- 🎨 **Basic theming** — colors, fonts, border, position (not full CSS)
- 🔄 **dmenu mode** — can act as a dmenu replacement (pipe input, get output)

**Basic config example:**
```ini
# ~/.config/tofi/config
width=600
height=400
font=monospace
font-size=16
background-color=#1e1e2e
text-color=#cdd6f4
selection-color=#f38ba8
border-color=#f38ba8
border-width=2
corner-radius=12
prompt-text=Search:
```

**Install:**
```bash
sudo pacman -S tofi
```

**Bind in Hyprland:**
```lua
hl.bind("SUPER+R", hl.dsp.exec_cmd("tofi"), {description = "App Launcher (Tofi)"} )
```

**dmenu mode (pipe input):**
```bash
# Show running windows — pipe into tofi
hyprctl clients | grep -E "class:" | tofi
```

---

## 5. 🎮 Anyrun — KRunner-like, Plugin-Powered

| | |
|---|---|
| **What** | A KRunner-like launcher — app launching, calculator, web search, file finder, shell commands, all in one box. Plugin-based architecture. |
| **Why** | Multiple "runners" (plugins) in one launcher. Like KDE KRunner but for Wayland. Extensible — write your own plugins. Async (non-blocking). |
| **When** | When you want a Swiss Army knife launcher that does everything — apps, math, search, files, shell. |
| **Config** | `~/.config/anyrun/config.ron` |
| **Ref** | https://github.com/Kirottu/anyrun |

```
  Anyrun:

  ┌──────────────────────────────────────────────────────────┐
  │                                                          │
  │         ┌──────────────────────────┐                    │
  │         │  🔍 █                     │                    │
  │         ├──────────────────────────┤                    │
  │         │  📱 Apps                  │  ← app launcher   │
  │         │  🔢 calc: 2+2 = 4        │  ← calculator     │
  │         │  🌐 Search: "weather"    │  ← web search      │
  │         │  📁 Files: readme.md     │  ← file finder     │
  │         │  💻 Shell: ls -la        │  ← shell command   │
  │         └──────────────────────────┘                    │
  │                                                          │
  │  Everything in one launcher. Like KDE KRunner.           │
  │  Plugin-based — add new "runners" anytime.               │
  │                                                          │
  └──────────────────────────────────────────────────────────┘
```

**Key features:**
- 🔌 **Plugin system** — apps, apps-search, files, shell, calculator, web search, symbols, and more
- ⚡ **Async** — non-blocking, doesn't freeze while searching
- 🎨 **Theming** — CSS-like styling (`.ron` config with nested style)
- 🔍 **Fuzzy matching** — find what you mean, not just what you type
- 🧩 **Extensible** — write plugins in Rust or via shell scripts

**Built-in plugins:**
- `applications` — launch installed apps
- `applications-search` — fuzzy app search
- `files` — find files in your home directory
- `shell` — run shell commands
- `ripgrep` — search file contents
- `websearch` — search the web
- `calc` — calculator
- `symbols` — Unicode/special character picker

**Basic config example:**
```ron
// ~/.config/anyrun/config.ron
Config(
    width: 600,
    height: 400,
    hide_icons: false,
    ignore_exclusive_zones: true,
    layer: Overlay,
    hide_if_key_unfocus: true,
    show_results_immediately: true,
    max_entries: 10,
    // Plugins:
    // applications, files, shell, ripgrep, websearch, calc, symbols
)
```

**Install:**
```bash
yay -S anyrun
# or from source:
cargo install --git https://github.com/Kirottu/anyrun
```

**Bind in Hyprland:**
```lua
hl.bind("SUPER+R", hl.dsp.exec_cmd("anyrun"), {description = "App Launcher (Anyrun)"} )
```

---

## 📊 Comparison Table

```
┌─────────────────────────────────────────────────────────────────────────────────────────┐
│                          LAUNCHER COMPARISON AT A GLANCE                                │
│                                                                                         │
│  Launcher    Speed      Features    Wayland    Theming      Complexity    Best For      │
│  ─────────  ─────────  ──────────  ─────────  ──────────   ───────────   ──────────    │
│  ★ Fuzzel   ⚡⚡ Fast   Basic       ✅ Native   Config INI   Easy          Daily driver  │
│  🌟 Rofi    ⚡ Fast    Everything  ⚠️ XWayland  CSS (.rasi)  Easy          Max power     │
│  📋 Wofi    ⚡ Fast    Apps        ✅ Native   GTK CSS      Easy          GTK lovers    │
│  🎯 Tofi    ⚡⚡⚡ Fastest Minimal     ✅ Native   Config INI   Easy          Minimalists   │
│  🎮 Anyrun  ⚡ Fast    Everything  ✅ Native   Ron + CSS    Medium        Swiss knife   │
└─────────────────────────────────────────────────────────────────────────────────────────┘
```

| Feature | ★ Fuzzel | Rofi | Wofi | Tofi | Anyrun |
|---|---|---|---|---|---|
| **App Launcher** | ✅ | ✅ | ✅ | ✅ | ✅ |
| **Window Switcher** | ❌ | ✅ | ✅ | ❌ | ✅ |
| **File Browser** | ❌ | ✅ | ❌ | ❌ | ✅ |
| **SSH Launcher** | ❌ | ✅ | ❌ | ❌ | ❌ |
| **Calculator** | ❌ | ❌ | ❌ | ❌ | ✅ |
| **Web Search** | ❌ | ❌ | ❌ | ❌ | ✅ |
| **Shell Commands** | ❌ | ❌ | ❌ | ✅ dmenu | ✅ |
| **Icon Support** | ✅ (font) | ✅ (full) | ✅ | ❌ | ✅ |
| **Custom Themes** | ⚠️ Basic | ✅ Full CSS | ✅ GTK CSS | ⚠️ Basic | ✅ CSS |
| **Wayland Native** | ✅ | ❌ XWayland | ✅ | ✅ | ✅ |
| **Dependencies** | Few | Many (GTK) | GTK | None | Rust + libs |
| **Config File** | INI | RASI | CSS + INI | INI | RON |

---

## 🤔 Which Should I Choose?

```
         What do you want?
              │
              ├── "Just launch apps. Fast." ──────────→ ★ Fuzzel
              │                                         (what you have!)
              │
              ├── "Absolute minimum. No bloat." ──────→ 🎯 Tofi
              │
              ├── "Match my GTK apps theming." ────────→ 📋 Wofi
              │
              ├── "I want EVERYTHING — modes, themes,
              │    SSH, files, windows, plugins." ─────→ 🌟 Rofi
              │
              └── "I want everything but in a single
                   launcher — apps + calc + search
                   + files + shell." ──────────────────→ 🎮 Anyrun
```

---

## 🔧 Installation & Setup

### Install (pick one):

```bash
# Fuzzel (recommended — what this repo uses)
sudo pacman -S fuzzel

# Rofi (feature-rich, many themes)
sudo pacman -S rofi

# Wofi (Wayland-native GTK)
sudo pacman -S wofi

# Tofi (minimal, fastest)
sudo pacman -S tofi

# Anyrun (KRunner-like, needs AUR or cargo)
yay -S anyrun
```

### Bind a Key (edit keybinds):

```lua
-- ~/.config/hypr/custom/keybinds.lua

-- Fuzzel (default)
hl.bind("SUPER+R", hl.dsp.exec_cmd("fuzzel"), {description = "App Launcher"} )

-- Rofi
-- hl.bind("SUPER+R", hl.dsp.exec_cmd("rofi -show drun"), {description = "App Launcher"} )

-- Wofi
-- hl.bind("SUPER+R", hl.dsp.exec_cmd("wofi --show drun"), {description = "App Launcher"} )

-- Tofi
-- hl.bind("SUPER+R", hl.dsp.exec_cmd("tofi"), {description = "App Launcher"} )

-- Anyrun
-- hl.bind("SUPER+R", hl.dsp.exec_cmd("anyrun"), {description = "App Launcher"} )
```

### Reload:

```bash
hyprctl reload
```

---

## 🔗 Swap Without Breaking Anything

Launchers are **completely independent** from the rest of the system. You can swap launchers without touching anything else.

```
┌──────────────────────────────────────────────────────────┐
│                                                          │
│  SWAP A LAUNCHER:                                        │
│                                                          │
│  1. Install the new one     sudo pacman -S <launcher>   │
│  2. Test it                 Run it from terminal         │
│  3. Change the keybind     Edit keybinds.lua            │
│  4. Reload                 hyprctl reload                │
│  5. Done                   🎉                            │
│                                                          │
│  Everything else stays the same:                         │
│  Hyprland ✅  Kitty ✅  Fish ✅  II ✅  Dolphin ✅     │
│                                                          │
└──────────────────────────────────────────────────────────┘
```

> 📖 [README.md](../README.md) — [Architecture section](#architecture) for how layers connect
> 📖 [MY_TOOLS.md](MY_TOOLS.md) — everything installed on your system
> 📖 [KNOWLEDGE_BASE.md](KNOWLEDGE_BASE.md) — full system deep-dive

---

## 📚 Related Files

| File | What It Covers |
|---|---|
| [README.md](../README.md) | 🏁 **START HERE** — full system overview |
| [MY_TOOLS.md](MY_TOOLS.md) | 🧰 Your system inventory — everything installed + how to try it |
| [KEYBINDS.md](KEYBINDS.md) | ⌨️ All keyboard shortcuts |
| [KNOWLEDGE_BASE.md](KNOWLEDGE_BASE.md) | 🧠 Full system deep-dive |
| [MEDIA_GUIDE.md](MEDIA_GUIDE.md) | 🎬 Screenshot, recording, wallpaper |

---

> **"One shortcut. Type. Enter. Done. That's a launcher."** 🔍
