# ⌨️ Keyboard Shortcuts Cheat Sheet

> All shortcuts in one place. Print this. Memorize it.
> Defined in: `~/.config/hypr/custom/keybinds.lua`

---

## 🪟 Window Management

```
┌──────────────────────────────────────┬─────────────────────────────┐
│  KEY                                │  ACTION                     │
├──────────────────────────────────────┼─────────────────────────────┤
│  ❌  Super + Q                      │  Close focused window       │
│  🔲  Super + Space                  │  Toggle float / tile       │
│  🖥️  Super + F                      │  Toggle fullscreen          │
│  📌  Super + P                      │  Pin window (always on top)│
│  📐  Super + L                      │  Toggle split direction     │
│  🏠  Super + G                      │  Toggle group               │
└──────────────────────────────────────┴─────────────────────────────┘
```

---

## 📋 Workspaces

```
┌──────────────────────────────────────┬─────────────────────────────┐
│  KEY                                │  ACTION                     │
├──────────────────────────────────────┼─────────────────────────────┤
│  1️⃣  Super + 1                      │  Go to workspace 1         │
│  2️⃣  Super + 2                      │  Go to workspace 2         │
│  3️⃣  Super + 3                      │  Go to workspace 3         │
│  4️⃣  Super + 4                      │  Go to workspace 4         │
│  5️⃣  Super + 5                      │  Go to workspace 5         │
│  6️⃣  Super + 6                      │  Go to workspace 6         │
│  7️⃣  Super + 7                      │  Go to workspace 7         │
│  8️⃣  Super + 8                      │  Go to workspace 8         │
│  9️⃣  Super + 9                      │  Go to workspace 9         │
│  0️⃣  Super + 0                      │  Go to workspace 10        │
├──────────────────────────────────────┼─────────────────────────────┤
│  📦  Super + Shift + 1-0            │  Move window to workspace   │
│  🔄  Super + Tab                    │  Next workspace             │
│  🔄  Super + Shift + Tab            │  Previous workspace         │
│  🖱️  Super + Scroll                 │  Cycle workspaces           │
└──────────────────────────────────────┴─────────────────────────────┘
```

---

## 🚀 Launch / Actions

```
┌──────────────────────────────────────┬─────────────────────────────┐
│  KEY                                │  ACTION                     │
├──────────────────────────────────────┼─────────────────────────────┤
│  🖥️  Super + Return                 │  Open terminal (Kitty)     │
│  🔍  Super + R                      │  App launcher (Fuzzel)      │
│  🖼️  Super + W                      │  Change wallpaper           │
│  📋  Super + V                      │  Clipboard history          │
│  📸  Super + S                      │  Screenshot region          │
│  🎨  Super + A                      │  Color picker               │
│  🔒  Super + L                      │  Lock screen                │
│  🚪  Super + Shift + Q              │  Log out / Exit Hyprland   │
└──────────────────────────────────────┴─────────────────────────────┘
```

---

## 🗓️ Calendar

```
┌──────────────────────────────────────┬─────────────────────────────┐
│  KEY                                │  ACTION                     │
├──────────────────────────────────────┼─────────────────────────────┤
│  🗓️  Alt + N                        │  Show Nepali calendar      │
│  📅  Alt + E                        │  Show English calendar     │
└──────────────────────────────────────┴─────────────────────────────┘
```

> ⚠️ Calendar shortcuts only work when using **II** bar (not Waybar / DMS).

---

## 🪟 Move / Resize Windows

```
┌──────────────────────────────────────┬─────────────────────────────┐
│  KEY                                │  ACTION                     │
├──────────────────────────────────────┼─────────────────────────────┤
│  🖱️  Super + Click + Drag           │  Move floating window       │
│  📐  Super + Right Click + Drag     │  Resize floating window     │
│  🧭  Super + Arrow Keys             │  Move focus to window       │
│  📦  Super + Shift + Arrow Keys     │  Move window (tiled)        │
│  ↔️  Super + Ctrl + Arrow Keys      │  Resize window              │
└──────────────────────────────────────┴─────────────────────────────┘
```

---

## 🏠 Hyprctl Commands (For When Shortcuts Break)

```bash
# Reload all config
hyprctl reload

# Get window info
hyprctl activewindow

# List all workspaces
hyprctl workspaces

# Switch to workspace by number
hyprctl dispatch workspace 3

# Move window to workspace
hyprctl dispatch movetoworkspace 5

# Kill Hyprland
hyprctl dispatch exit
```

---

## 📝 How To Add Your Own Shortcuts

```bash
# Open the keybinds file
nano ~/.config/hypr/custom/keybinds.lua
```

Add a line like:
```lua
hl.bind("SUPER+B", hl.dsp.exec_cmd("qutebrowser"), {description = "Open qutebrowser"} )
```

Then reload:
```bash
hyprctl reload
```

---

## 🎯 Quick Reference (All In One Table)

| Key | Action |
|-----|--------|
| `Super + Q` | ❌ Close window |
| `Super + Space` | 🔲 Toggle float |
| `Super + F` | 🖥️ Fullscreen |
| `Super + Return` | 🖥️ Open terminal |
| `Super + R` | 🔍 App launcher |
| `Super + W` | 🖼️ Wallpaper |
| `Super + V` | 📋 Clipboard |
| `Super + S` | 📸 Screenshot |
| `Super + L` | 🔒 Lock screen |
| `Super + 1-0` | 🔢 Workspace |
| `Super + Shift + 1-0` | 📦 Move to workspace |
| `Super + Shift + Q` | 🚪 Log out |
| `Alt + N` | 🗓️ Nepali calendar |
| `Alt + E` | 📅 English calendar |

---

## 📚 Related Files

| File | What it covers |
|------|----------------|
| `README.md` | 🏁 Start here |
| `FILE_GUIDE.md` | 📋 What every config file does |
| `KNOWLEDGE_BASE.md` | 🧠 Full system explanation |
