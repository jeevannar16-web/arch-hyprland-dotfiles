# 📁 File Managers for Linux / Wayland

> A beginner-friendly guide to every file manager worth knowing — GUI and TUI, compared side by side.
> Part of the [Arch Hyprland dotfiles](../README.md) collection.

---

## 📖 Table of Contents

| # | Section | What You'll Learn |
|---|---------|-------------------|
| 0 | [🗺️ What Is a File Manager?](#0-what-is-a-file-manager) | The basics — GUI vs TUI explained |
| 1 | [📁 Dolphin ★](#1--dolphin--kde) | KDE's powerhouse — split pane, tabs, embedded terminal |
| 2 | [🪶 Thunar](#2--thunar--xfce) | XFCE's lightweight workhorse — fast and simple |
| 3 | [🗂️ Nautilus](#3--nautilus--gnome) | GNOME's clean browser — minimal by design |
| 4 | [📂 Yazi](#4--yazi--terminal) | Vim-like TUI — image previews in your terminal |
| 5 | [📄 lf](#5--lf--terminal) | Ranger's Go successor — ultra-minimal and scriptable |
| 6 | [📊 Comparison](#6--comparison-table) | Every file manager in one table |
| 7 | [🤔 Which Should I Choose?](#7--which-should-i-choose) | Decision tree to pick yours |

---

## 0. What Is a File Manager?

A **file manager** is the app you use to browse, copy, move, rename, and delete files. On Windows it's called Explorer. On macOS it's Finder. On Linux you get to **choose**.

```
┌──────────────────────────────────────────────────────────────────────┐
│                                                                      │
│  TWO TYPES OF FILE MANAGERS:                                        │
│                                                                      │
│  ┌────────────────────────────────┐  ┌────────────────────────────┐ │
│  │  🖼️  GUI FILE MANAGER          │  │  📟  TUI FILE MANAGER      │ │
│  │  (Graphical)                   │  │  (Terminal)                 │ │
│  │                                │  │                              │ │
│  │  • Windows, buttons, icons     │  │  • Text inside your         │ │
│  │  • Click to navigate           │  │    terminal window          │ │
│  │  • Drag and drop files         │  │  • Keyboard to navigate     │ │
│  │  • Visual previews             │  │  • Vim-like keybindings     │ │
│  │                                │  │  • Can preview images too!  │ │
│  │  Dolphin, Thunar, Nautilus     │  │  Yazi, lf, ranger           │ │
│  └────────────────────────────────┘  └────────────────────────────┘ │
│                                                                      │
│  GUI = point and click. TUI = type and navigate.                    │
│  Both manage files. Pick what fits your workflow.                   │
│                                                                      │
└──────────────────────────────────────────────────────────────────────┘
```

> 🏗️ **How file managers fit in your system:** See [ARCHITECTURE.md](ARCHITECTURE.md) for the full system stack — file managers live at the **apps layer**, running on top of your compositor (Hyprland) and display protocol (Wayland).

---

## 1. 📁 Dolphin ★ — KDE

| | |
|---|---|
| **What** | KDE Plasma's default file manager. The most feature-rich GUI file manager on Linux — split pane, tabs, built-in terminal, preview panel, network browsing, breadcrumbs, and plugin support. |
| **Why** | No other Linux file manager comes close to Dolphin's feature set. Split pane for side-by-side comparison. Embedded terminal (F4) so you never leave. Preview panel for quick file peeks. |
| **When** | When you want a power-user file manager that does everything in one window. Great for anyone migrating from Windows Explorer or macOS Finder who wants *more*. |
| **Config** | Right-click → *Configure Dolphin* (GUI settings). No config file to edit. |
| **Install** | `sudo pacman -S dolphin` |
| **Ref** | https://apps.kde.org/dolphin |

```
  Dolphin — what it looks like on your screen:

  ┌──────────────────────────────────────────────────────────────────┐
  │  📁 Dolphin — ~/Documents                                   □ ✕ │
  ├──────────────────────────────────────────────────────────────────┤
  │  ← → ↑ │ 📁 ~/Documents                              │ 🔍  │ ⚙ │
  ├────────────────────────────────────┬─────────────────────────────┤
  │                                    │                             │
  │  📁 Projects/                      │  Preview Panel (F11)        │
  │  📁 Notes/                         │  ┌───────────────────────┐ │
  │  📄 resume.pdf                     │  │                       │ │
  │  📄 budget.ods                     │  │  # Meeting Notes       │ │
  │  📄 notes.md                       │  │                       │ │
  │  🖼️ wallpaper.jpg                  │  │  - Discuss Q3 goals    │ │
  │                                    │  │  - Review budget       │ │
  │                                    │  │  - Plan hiring         │ │
  │                                    │  │                       │ │
  │                                    │  └───────────────────────┘ │
  ├────────────────────────────────────┴─────────────────────────────┤
  │  fish ➜ █                  ← Embedded terminal (F4)             │
  └──────────────────────────────────────────────────────────────────┘
```

**Key features:**
- 📑 **Tabs** — open multiple folders in one window (Ctrl+T)
- ⬅️➡️ **Split pane** — view two folders side by side (F3)
- 💻 **Embedded terminal** — command line right inside Dolphin (F4)
- 🔍 **Preview panel** — see file contents without opening them (F11)
- 🏠 **Breadcrumb navigation** — click any folder in the path to jump there
- 🌐 **Network browsing** — access SMB, FTP, SFTP shares
- 🖼️ **Thumbnails** — image, video, and PDF previews in the file list
- 🔌 **Plugins** — extend with additional services (Dropbox, Git, etc.)

> 💡 **Tip:** Dolphin works great on Hyprland even though it's a KDE app. You don't need KDE Plasma — just install `dolphin` and `kio` packages.

### 📊 Why Dolphin? — The User Psychology

Dolphin is the "power user's file manager." It doesn't try to be simple — it tries to be complete.

```
┌──────────────────────────────────────────────────────────────────────────────┐
│                                                                              │
│  THE FILE MANAGER SPECTRUM:                                                  │
│                                                                              │
│  Minimal ←──────────────────────────────────────────────────→ Feature-rich  │
│                                                                              │
│  Thunar            Nautilus           Yazi (TUI)            ★ DOLPHIN ★    │
│  (fast, simple)   (GNOME clean)      (keyboard-driven)     (everything)     │
│                                                                              │
│  WHY PEOPLE PICK DOLPHIN:                                                   │
│                                                                              │
│  • Split pane (F3) → see two folders at once. Drag files between them.      │
│  • Embedded terminal (F4) → run commands without leaving the file manager.  │
│  • Preview panel (F11) → see file contents without opening them.            │
│  • Breadcrumb nav → click any folder in the path bar to jump.               │
│  • Tabs → multiple folders in one window.                                    │
│                                                                              │
│  Once you get used to F3 + F4 + F11, other file managers feel "broken"      │
│  because you keep pressing those keys and nothing happens.                   │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

**Why users choose Dolphin over alternatives:**
| Factor | Thunar | Nautilus | Dolphin |
|---|---|---|---|
| Split Pane | ❌ | ❌ | ✅ (F3) |
| Embedded Terminal | ❌ | ❌ | ✅ (F4) |
| Preview Panel | ❌ | ✅ Limited | ✅ (F11) |
| Tabs | ❌ | ✅ | ✅ |
| Network Browsing | ✅ Basic | ✅ Basic | ✅ SMB/FTP/SFTP |
| Keyboard Shortcuts | ⚠️ Basic | ⚠️ Basic | ✅ Full |
| Startup Speed | ⚡ Fast | ⚡ Fast | ⏳ Slower |

**Who uses Dolphin?** Power users, developers, and anyone who manages files all day. People who have tried "simpler" file managers and found them limiting. Ex-Windows users who want something as capable as Explorer (but better).

**The tradeoff:** Dolphin takes 1-2 seconds to open vs Thunar's instant launch. It's a KDE app with KDE dependencies. But once it's open, nothing else matches its feature density.

**One thing Dolphin users say:**
> *"I tried Thunar. It was fast. But Dolphin's split pane + terminal combo is irreplaceable once you get used to it."*

---

## 2. 🪶 Thunar — XFCE

| | |
|---|---|
| **What** | XFCE's default file manager. Lightweight, fast, and practical — a good middle ground between Dolphin's power and Nautilus's simplicity. |
| **Why** | Faster startup than Dolphin. Lighter on resources. Still has tabs, custom actions, and bulk rename. No KDE/GNOME dependency bloat. |
| **When** | When you want something lighter than Dolphin but more capable than Nautilus. Great for minimal setups where every megabyte counts. |
| **Config** | Edit → Preferences (GUI). Custom actions via Edit → Configure Custom Actions. |
| **Install** | `sudo pacman -S thunar` |
| **Ref** | https://docs.xfce.org/xfce/thunar/start |

```
  Thunar — clean and fast:

  ┌──────────────────────────────────────────────────────────────────┐
  │  📁 Thunar — ~/Downloads                                     □ ✕ │
  ├──────────────────────────────────────────────────────────────────┤
  │  ← → ↑ │ 📁 ~/Downloads                                  │ 🔍 │
  ├──────────────────────────────────────────────────────────────────┤
  │                                                                  │
  │  📁 Documents/        📄 resume.pdf        🖼️ screenshot.png     │
  │  📁 Music/            📄 notes.txt         🎵 track01.mp3        │
  │  📁 Videos/           📄 script.sh         📦 backup.tar.gz      │
  │                                                                  │
  │                                                                  │
  │                                                                  │
  │                                                                  │
  └──────────────────────────────────────────────────────────────────┘

  Simple. Fast. No split pane, but has tabs and custom actions.
  Custom actions let you right-click → "Compress", "Open with...", etc.
```

**Key features:**
- 📑 **Tabs** — multiple folders in one window (Ctrl+T)
- ⚡ **Fast** — lighter and quicker than Dolphin
- 🎬 **Custom actions** — right-click menu you define yourself
- 📦 **Bulk rename** — rename many files at once (Ctrl+R)
- 🔧 **Customizable toolbar** — add/remove buttons
- 🖼️ **Thumbnails** — image previews in the file list
- 🔌 **Custom actions** — create your own right-click menu entries

> 💡 **Custom action example:** Right-click a `.jpg` → "Convert to WebP" using a script you define. No terminal needed.

---

## 3. 🗂️ Nautilus — GNOME

| | |
|---|---|
| **What** | GNOME's default file manager (also called "Files"). Clean, minimal, modern design — does less on purpose. |
| **Why** | The cleanest-looking file manager. Simple search. Grid/list views. Zero clutter. Designed for quick browsing, not power-user file operations. |
| **When** | When you want a pretty, no-fuss file manager for quick browsing. Great if you rarely do complex file operations. |
| **Config** | GNOME Settings → Defaults (limited). Some tweaks via `dconf-editor`. |
| **Install** | `sudo pacman -S nautilus` |
| **Ref** | https://apps.gnome.org/Nautilus |

```
  Nautilus — minimalist by design:

  ┌──────────────────────────────────────────────────────────────────┐
  │  📁 Files                                                  □ ✕  │
  ├──────────────────────────────────────────────────────────────────┤
  │  ← → ↑ │ 📁 Home                                       │ 🔍   │
  ├──────────────────────────────────────────────────────────────────┤
  │                                                                  │
  │  ┌────────┐  ┌────────┐  ┌────────┐  ┌────────┐               │
  │  │ 📁     │  │ 📁     │  │ 📁     │  │ 📁     │               │
  │  │ Docs   │  │ Down.  │  │ Music  │  │ Pics   │               │
  │  └────────┘  └────────┘  └────────┘  └────────┘               │
  │                                                                  │
  │  ┌────────┐  ┌────────┐                                        │
  │  │ 📁     │  │ 📄     │                                        │
  │  │ Videos │  │ readme │                                        │
  │  └────────┘  └────────┘                                        │
  │                                                                  │
  └──────────────────────────────────────────────────────────────────┘

  Grid view. Clean. That's it.
  No split pane. No terminal. No custom actions.
  Just browse your files. Nothing more.
```

**Key features:**
- 🔍 **Built-in search** — type to search instantly (Ctrl+F)
- 📋 **List and grid views** — toggle between icon grid and detailed list
- 🖼️ **Image preview** — quick view without opening an app
- 🏷️ **Tags** — tag files for easy organization
- 🔗 **Sidebar bookmarks** — pin your favorite folders
- 🧹 **Trash management** — built-in trash with auto-empty

> ⚠️ **Limitation:** No split pane, no embedded terminal, no custom actions. Nautilus intentionally keeps things simple. If you need more, use Dolphin or Thunar.

---

## 4. 📂 Yazi — Terminal

| | |
|---|---|
| **What** | A blazing-fast terminal (TUI) file manager written in Rust. Vim-like keybindings. Image previews inside your terminal. Async operations. |
| **Why** | Never leave your terminal. If you know Vim, you already know Yazi. Image previews in the right panel. Async = handles thousands of files without freezing. |
| **When** | When you want to manage files without leaving the terminal. Perfect for developers who live in the command line. Vim users especially love this. |
| **Config** | `~/.config/yazi/` (YAML + TOML) |
| **Install** | `yay -S yazi` or `cargo install --git https://github.com/sxyazi/yazi` |
| **Ref** | https://github.com/sxyazi/yazi |

```
  Yazi — three-column TUI in your terminal:

  ┌──────────────────────────────────────────────────────────────────┐
  │  Yazi — ~/Documents                                             │
  ├────────────────────┬────────────────────┬────────────────────────┤
  │  ~/                │  ~/Documents/      │  Preview               │
  │                    │                    │                        │
  │  ▶ Documents/      │  ▶ Projects/       │  # Meeting Notes       │
  │    Downloads/      │    scripts/        │                        │
  │    Music/          │  📄 README.md  ◄── │  - Discuss Q3 goals    │
  │    Pictures/       │  📄 main.py        │  - Review budget       │
  │    Videos/         │  📄 config.yaml    │  - Plan hiring         │
  │                    │                    │                        │
  ├────────────────────┴────────────────────┴────────────────────────┤
  │  1/12 items   │ 2.3 KB selected   │ q: quit   /: search        │
  └──────────────────────────────────────────────────────────────────┘
```

**Key bindings (vim-style):**
```
  NAVIGATION              FILE OPS               OTHER
  ──────────              ─────────              ─────
  j / k        move       dd    cut              q      quit
  h / l        parent/    yy    copy             /      search
               enter      pp    paste            :      command
  gg / G       top/bottom x     delete           ~      home
  Ctrl+d / u   half page  a     rename           .      toggle hidden
  ← →          back/forw  z     cd              Ctrl+r  refresh
```

**Key features:**
- ⚡ **Async** — handles massive directories without lag (Rust-powered)
- 🖼️ **Image preview** — see images right in the terminal panel
- 🎨 **Theme system** — fully customizable colors and layout
- 🔌 **Plugin system** — extend with Lua plugins
- 📋 **Multi-select** — select many files for batch operations
- 🔍 **Fuzzy search** — find files fast
- 📦 **Archive support** — browse inside .zip, .tar, .7z without extracting

> 💡 **Tip:** Install `ueberzugpp` or `sixel` for image previews in the terminal panel. Without them you get text-only previews.

---

## 5. 📄 lf — Terminal

| | |
|---|---|
| **What** | A minimal terminal file manager inspired by `ranger`, written in Go. Lightweight, scriptable, and fast — the terminal equivalent of a Swiss Army knife. |
| **Why** | Lighter than Yazi. Config is a shell script (lfrc) — you can do *anything*. Ultra-scriptable: preview files with any command you want. |
| **When** | When you want a minimal TUI file manager with maximum scriptability. Great for power users who want full control over every behavior. |
| **Config** | `~/.config/lf/lfrc` (shell script!) |
| **Install** | `sudo pacman -S lf` |
| **Ref** | https://github.com/gokcehan/lf |

```
  lf — clean three-column layout:

  ┌──────────────────────────────────────────────────────────────────┐
  │                                                                  │
  │  ~/                  │  ~/Documents/          │                  │
  │                      │                        │                  │
  │  Documents/          │  Projects/             │  README.md       │
  > Downloads/           │  README.md             │  ───────────     │
  │  Music/              │  main.py               │  This is a       │
  │  Pictures/           │  config.yaml           │  project readme  │
  │  Videos/             │                        │  file.           │
  │                      │                        │                  │
  │  12 items            │                        │                  │
  └──────────────────────────────────────────────────────────────────┘

  Config is a SHELL SCRIPT (lfrc):
  ─────────────────────────────────
  # Preview with bat for text, chafa for images
  on-select = &{
      lf -remote "draw-preview"
  }

  # Open files with xdg-open
  cmd open &{ xdg-open "$f" }

  You can write any shell logic in your config.
  That's the power of lf.
```

**Key bindings:**
```
  NAVIGATION              FILE OPS               OTHER
  ──────────              ─────────              ─────
  j / k        move       dd    cut              q      quit
  h / l        parent/    yy    copy             /      search
               enter      pp    paste            :      shell
  gg / G       top/bottom x     delete           ~      home
  Ctrl+d / u   half page     (use shell cmd)    .      toggle hidden
  ← →          back/forw  ren   rename           z      cd (frecency)
```

**Key features:**
- ⚡ **Fastest** — Go binary, near-instant startup
- 📝 **Shell script config** — your `lfrc` can do anything Bash can
- 🔌 **Preview commands** — use `bat` for text, `chafa`/`ueberzug` for images
- 📋 **Multi-select** — Space to select, `:delete` to batch delete
- 🔍 **Search** — `/` to search, `n`/`N` for next/prev
- 🧩 **Icons** — add devicons or nerd fonts for pretty file icons
- 📦 **Open with** — define your own "open" command per file type

> 💡 **Pro move:** Use `lf` with `zoxide` for instant directory jumping. Type `z doc` and lf takes you to `~/Documents`.

---

## 6. 📊 Comparison Table

### GUI File Managers

| Feature | 📁 Dolphin ★ | 🪶 Thunar | 🗂️ Nautilus |
|---|---|---|---|
| **Desktop** | KDE | XFCE | GNOME |
| **Split Pane** | ✅ F3 | ❌ | ❌ |
| **Tabs** | ✅ | ✅ | ❌ |
| **Embedded Terminal** | ✅ F4 | ❌ | ❌ |
| **Preview Panel** | ✅ F11 | ❌ | ❌ |
| **Custom Actions** | ✅ | ✅ | ❌ |
| **Bulk Rename** | ✅ | ✅ | ❌ |
| **Network Browsing** | ✅ SMB/FTP | ❌ | ❌ |
| **Search** | ✅ | ✅ | ✅ (best) |
| **Resource Usage** | 🔶 Medium | 🟢 Light | 🟡 Medium |
| **Startup Speed** | 🟡 Medium | 🟢 Fast | 🟢 Fast |
| **Plugin Support** | ✅ KIO | ❌ | ❌ |
| **Theming** | ✅ KDE themes | 🟡 Limited | 🟡 GNOME themes |
| **Difficulty** | Easy | Easy | Easy |

### TUI File Managers

| Feature | 📂 Yazi | 📄 lf |
|---|---|---|
| **Language** | Rust | Go |
| **Config Format** | YAML + TOML | Shell script |
| **Image Preview** | ✅ Built-in | ✅ (via chafa/ueberzug) |
| **Async Operations** | ✅ (native) | ✅ (native) |
| **Vim Keybindings** | ✅ (identical) | ✅ (similar) |
| **Plugin System** | ✅ Lua plugins | ✅ Shell scripts |
| **Multi-select** | ✅ | ✅ |
| **Archive Browsing** | ✅ Built-in | ❌ (needs tools) |
| **Frecency (z-like)** | ✅ Built-in | ✅ (via zoxide) |
| **Config Complexity** | Medium | Hard (shell scripting) |
| **Resource Usage** | 🟢 Low | 🟢 Lowest |
| **Startup Speed** | 🟢 Fast | 🟢 Fastest |
| **Difficulty** | Medium | Medium |

### GUI vs TUI — Head to Head

```
┌──────────────────────────────────────────────────────────────────────┐
│                                                                      │
│  GUI FILE MANAGERS                    TUI FILE MANAGERS             │
│  ══════════════════                   ═══════════════════           │
│                                                                      │
│  ✅ Visual, intuitive                ✅ Never leave terminal        │
│  ✅ Drag and drop                    ✅ Vim keybindings             │
│  ✅ Image previews (thumbnails)      ✅ Image previews (in TUI!)   │
│  ✅ Beginner-friendly                ✅ Scriptable & automatable   │
│  ✅ No learning curve                ✅ Faster (no GUI overhead)    │
│                                                                      │
│  ❌ Heavier on resources             ❌ No drag and drop            │
│  ❌ Window management overhead       ❌ Learning curve (vim keys)   │
│  ❌ Slower for power users           ❌ Need terminal open          │
│                                                                      │
│  Best for:                           Best for:                      │
│  • Daily browsing                    • Developers                   │
│  • Beginners                         • Vim users                    │
│  • Drag-and-drop workflows           • Server/SSH work              │
│  • Visual file management            • Keyboard-only workflows      │
│                                                                      │
└──────────────────────────────────────────────────────────────────────┘
```

---

## 7. 🤔 Which Should I Choose?

```
  Do you prefer GUI (click) or terminal (keyboard)?
       │
       ├── GUI (click)
       │       │
       │       ├── Do you want maximum features?
       │       │        │
       │       │        ├── YES ────── 📁 Dolphin ★
       │       │        │              (split pane, terminal, preview,
       │       │        │               network, tabs — everything)
       │       │        │
       │       │        └── NO ─── Do you want simple and pretty?
       │       │                    │
       │       │                    ├── YES ── 🗂️ Nautilus
       │       │                    │          (clean, minimal, GNOME)
       │       │                    │
       │       │                    └── NO ── 🪶 Thunar
       │       │                               (lightweight, fast, XFCE)
       │       │
       │       └── Want the best of both worlds?
       │                │
       │                └── Use Dolphin + a TUI manager together!
       │                    (GUI for browsing, TUI for quick ops)
       │
       └── TUI (keyboard)
               │
               ├── Do you want image previews and plugin ecosystem?
               │        │
               │        ├── YES ── 📂 Yazi
               │        │          (image previews, Lua plugins,
               │        │           async, active development)
               │        │
               │        └── NO ── 📄 lf
               │                   (lightest, shell-script config,
               │                    max scriptability)
               │
               └── Not sure?
                        │
                        └── Start with Yazi — it's easier to learn.
                            Switch to lf later if you want more control.
```

---

## 🗺️ How File Managers Fit Your System

```
┌──────────────────────────────────────────────────────────────────────┐
│  📁 FILE MANAGERS in the system stack                                │
│                                                                      │
│  ┌──────────────────────────────────────────────────────────────┐   │
│  │  🧑 You                                                      │   │
│  └──────────────────────────┬───────────────────────────────────┘   │
│                             │                                       │
│                             ▼                                       │
│  ┌──────────────────────────────────────────────────────────────┐   │
│  │  📱 Your Apps                                                 │   │
│  │  📁 Dolphin / Thunar / Nautilus / Yazi / lf  ◄── YOU ARE HERE│   │
│  │  🖥️ Kitty  │  🌐 Browser  │  🤖 opencode  │  📝 Neovim      │   │
│  └──────────────────────────┬───────────────────────────────────┘   │
│                             │                                       │
│                             ▼                                       │
│  ┌──────────────────────────────────────────────────────────────┐   │
│  │  🐚 Shell (Fish)   │   🖥️ Terminal (Kitty)                   │   │
│  └──────────────────────────┬───────────────────────────────────┘   │
│                             │                                       │
│                             ▼                                       │
│  ┌──────────────────────────────────────────────────────────────┐   │
│  │  ⚡ Quickshell + 🎯 II  (bar, panels, lock screen)           │   │
│  └──────────────────────────┬───────────────────────────────────┘   │
│                             │                                       │
│                             ▼                                       │
│  ┌──────────────────────────────────────────────────────────────┐   │
│  │  🪟 Hyprland (compositor)  │  🎨 Wayland (display protocol)  │   │
│  └──────────────────────────┬───────────────────────────────────┘   │
│                             │                                       │
│                             ▼                                       │
│  ┌──────────────────────────────────────────────────────────────┐   │
│  │  🐧 Linux Kernel  │  💻 Hardware                              │   │
│  └──────────────────────────────────────────────────────────────┘   │
│                                                                      │
│  File managers are just apps. They run on top of everything else.   │
│  GUI file managers run in their own windows (managed by Hyprland). │
│  TUI file managers run inside your terminal (Kitty + Fish).        │
│                                                                      │
└──────────────────────────────────────────────────────────────────────┘
```

> 🏗️ **See also:** [ARCHITECTURE.md](ARCHITECTURE.md) for the complete system architecture, and [MY_TOOLS.md](MY_TOOLS.md) for everything installed on this system.

---

## 📚 Related Files

| File | What It Covers |
|---|---|
| [README.md](../README.md) | 🏁 **START HERE** — beginner guide with quick wins |
| [MY_TOOLS.md](MY_TOOLS.md) | 🧰 Your system inventory — everything installed + how to try it |
| [KNOWLEDGE_BASE.md](KNOWLEDGE_BASE.md) | 🧠 Full system deep-dive |
| [KEYBINDS.md](KEYBINDS.md) | ⌨️ All keyboard shortcuts in one printable page |
| [FILE_GUIDE.md](FILE_GUIDE.md) | 📋 Every individual file explained |
| [ARCHITECTURE.md](ARCHITECTURE.md) | 🏗️ System architecture — how all layers connect |

---

## 🏁 Install Cheat Sheet

```bash
# GUI file managers (pick one or more)
sudo pacman -S dolphin          # ★ KDE (most features)
sudo pacman -S thunar           # XFCE (lightweight)
sudo pacman -S nautilus         # GNOME (minimal)

# TUI file managers (pick one or more)
yay -S yazi                     # ★ Vim-like, image previews
sudo pacman -S lf               # Minimal, scriptable

# Dependencies for image previews in TUI managers
sudo pacman -S file             # MIME type detection (for both)
yay -S ueberzugpp               # Image previews (Yazi/lf)
sudo pacman -S chafa            # Alternative image preview (lf)
```

> **💡 Recommendation for Hyprland:** Install **Dolphin** (GUI) + **Yazi** (TUI). Use Dolphin for daily browsing, Yazi for quick terminal file operations. Best of both worlds.

---

> **"A file manager is just a window into your filesystem. Pick the window that fits your eyes and your fingers."** 🐧
