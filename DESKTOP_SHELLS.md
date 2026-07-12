# 🖥️ Desktop Shells — Try Before You Pick

> These are **visual desktop shells** (bars, menus, widgets) — NOT terminal shells (Bash/Fish/Zsh).

## What's Installed

```
📁 ~/.config/
├── 📁 quickshell/
│   ├── 📁 ii/          ← II / ii-vynx  [Super+Shift+I]
│   └── 📁 sshell/      ← sshell        [Super+Shift+S]
│
📁 ~/.local/src/ambxst/  ← Ambxst        [Super+Shift+A]
```

## Quick Comparison

| Shell | Engine | RAM | Looks like | Status |
|-------|--------|-----|------------|--------|
| **II / ii-vynx** | Quickshell | ~200MB | Material You sidebar | ✅ Installed |
| **sshell** | Quickshell | ~150MB | II lite, simpler | ✅ Installed |
| **Ambxst** | Quickshell | ~200MB | Modern, feature-rich | ✅ Installed |
| **JaKooLit** | waybar/rofi | ~80MB | Traditional Linux rice | ❌ Not yet |

## Tree View

```
Quickshell shells (all installed, switch anytime):
├── Super+Shift+I → II / ii-vynx  (your original)
├── Super+Shift+S → sshell         (lighter alternative)
└── Super+Shift+A → Ambxst         (feature-rich)

Traditional (not installed):
└── JaKooLit — waybar/rofi (lighter but different)
```

## Switch Between Shells

| Keybind | Shell | Command |
|---------|-------|---------|
| `Super+Shift+I` | II / ii-vynx | `killall qs; qs -c ii &` |
| `Super+Shift+S` | sshell | `killall qs; qs -p ~/.config/quickshell/sshell/shell.qml &` |
| `Super+Shift+A` | Ambxst | `killall qs; ambxst &` |

## Revert Any Shell

### ii-vynx → original II
```bash
rm -rf ~/.config/quickshell/ii
cp -a ~/.config/quickshell/ii.backup* ~/.config/quickshell/ii
```

### sshell
```bash
rm -rf ~/.config/quickshell/sshell
```

### Ambxst
```bash
ambxst goodbye
rm -f ~/.local/bin/ambxst
```

### JaKooLit (if installed later)
```bash
rm -rf ~/.config && mv ~/.config-backup-* ~/.config
```
