#!/usr/bin/env python3
"""Parse natural language commands and execute system actions."""
import subprocess
import re
import shlex
import sys
import os
from datetime import datetime

def say(text):
    """Speak text or show notification."""
    try:
        subprocess.run(["espeak-ng", text], capture_output=True, timeout=5)
    except:
        try:
            subprocess.run(["espeak", text], capture_output=True, timeout=5)
        except:
            notify(text)

def notify(text):
    print(f"  🤖 {text}")
    subprocess.run(["notify-send", "-t", "1500", "🤖 Jarvis", text],
                   capture_output=True)

def hyprctl(cmd):
    return subprocess.run(["hyprctl", "dispatch"] + shlex.split(cmd),
                         capture_output=True, text=True)

def launch(app):
    subprocess.Popen(app, shell=True, start_new_session=True,
                     stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)

# ─── Command Map ───────────────────────────────────────────────────────

COMMANDS = {
    # ── Type text (must be before general word matches) ──
    r"\btype\s+(.+)\b": lambda m: subprocess.run(["wtype", m.group(1)], capture_output=True),
    r"\bwrite\s+(.+)\b": lambda m: subprocess.run(["wtype", m.group(1)], capture_output=True),
    r"\bsearch\s+(for\s+)?(.+)\b": lambda m: launch(f"{BROWSER} https://duckduckgo.com/?q={m.group(2).replace(' ', '+')}"),

    # ── App Launches ──
    r"\bopen\s+kitty\b": lambda m: launch("kitty"),
    r"\bopen\s+terminal\b": lambda m: launch("kitty"),
    r"\bopen\s+browser\b": lambda m: launch("opera"),
    r"\bopen\s+files\b": lambda m: launch("dolphin"),
    r"\bopen\s+file.?manager\b": lambda m: launch("dolphin"),
    r"\bopen\s+music\b": lambda m: launch("opera"),
    r"\blaunch\s+(\w+)\b": lambda m: launch(m.group(1)),

    # ── Close Window ──
    r"\bclose\s+(window|this)\b": lambda m: hyprctl("killactive"),
    r"\b(close|kill)\s+(ai|a\.?i\.?)\b": lambda m: subprocess.run(["qs", "-c", "ii", "ipc", "call", "sidebarLeft", "close"]),
    r"\bclose\s+(\w+)\b": lambda m: subprocess.run(["pkill", "-f", m.group(1)]),

    # ── Workspace ──
    r"\bgo\s+to\s+workspace\s+(\d+)\b": lambda m: hyprctl(f"workspace {m.group(1)}"),
    r"\bswitch\s+to\s+workspace\s+(\d+)\b": lambda m: hyprctl(f"workspace {m.group(1)}"),
    r"\bmove\s+(to\s+)?workspace\s+(\d+)\b": lambda m: hyprctl(f"movetoworkspace {m.group(2)}"),
    r"\bworkspace\s+(\d+)\b": lambda m: hyprctl(f"workspace {m.group(1)}"),
    r"\bnext\s+workspace\b": lambda m: hyprctl("workspace +1"),
    r"\bprevious\s+workspace\b": lambda m: hyprctl("workspace -1"),
    r"\bprev\s+workspace\b": lambda m: hyprctl("workspace -1"),

    # ── Screenshot ──
    r"\bscreenshot\b": lambda m: launch("grim -g \"$(slurp)\" ~/Pictures/$(date +%Y%m%d_%H%M%S).png"),
    r"\btake\s+a\s+screenshot\b": lambda m: launch("grim -g \"$(slurp)\" ~/Pictures/$(date +%Y%m%d_%H%M%S).png"),
    r"\bcapture\s+(screen|region)\b": lambda m: launch("grim -g \"$(slurp)\" ~/Pictures/$(date +%Y%m%d_%H%M%S).png"),

    # ── Lock / Suspend ──
    r"\block\s+(screen|system)\b": lambda m: launch("hyprlock"),
    r"\block\b": lambda m: launch("hyprlock"),
    r"\bsuspend\b": lambda m: launch("systemctl suspend"),
    r"\bsleep\b": lambda m: launch("systemctl suspend"),

    # ── Media Control ──
    r"\bplay\b": lambda m: subprocess.run(["playerctl", "play"]),
    r"\bpause\b": lambda m: subprocess.run(["playerctl", "pause"]),
    r"\bnext\s+(track|song)\b": lambda m: subprocess.run(["playerctl", "next"]),
    r"\bprevious\s+(track|song)\b": lambda m: subprocess.run(["playerctl", "previous"]),
    r"\bprev\s+(track|song)\b": lambda m: subprocess.run(["playerctl", "previous"]),
    r"\bplay.?pause\b": lambda m: subprocess.run(["playerctl", "play-pause"]),
    r"\bstop\s+music\b": lambda m: subprocess.run(["playerctl", "stop"]),

    # ── Volume ──
    r"\bvolume\s+up\b": lambda m: subprocess.run(["pactl", "set-sink-volume", "@DEFAULT_SINK@", "+10%"]),
    r"\bvolume\s+down\b": lambda m: subprocess.run(["pactl", "set-sink-volume", "@DEFAULT_SINK@", "-10%"]),
    r"\bvolume\s+(\d+)\b": lambda m: subprocess.run(["pactl", "set-sink-volume", "@DEFAULT_SINK@", f"{m.group(1)}%"]),
    r"\bset\s+volume\s+(\d+)\b": lambda m: subprocess.run(["pactl", "set-sink-volume", "@DEFAULT_SINK@", f"{m.group(1)}%"]),
    r"\bmute\b": lambda m: subprocess.run(["pactl", "set-sink-mute", "@DEFAULT_SINK@", "toggle"]),
    r"\bunmute\b": lambda m: subprocess.run(["pactl", "set-sink-mute", "@DEFAULT_SINK@", "0"]),

    # ── Brightness ──
    r"\bbrightness\s+up\b": lambda m: subprocess.run(["brightnessctl", "set", "+10%"]),
    r"\bbrightness\s+down\b": lambda m: subprocess.run(["brightnessctl", "set", "10%-"]),
    r"\bbrightness\s+(\d+)\b": lambda m: subprocess.run(["brightnessctl", "set", f"{m.group(1)}%"]),

    # ── Information ──
    r"\bwhat\s+time\s+is\s+it\b": lambda m: say(f"The time is {datetime.now():%I:%M %p}"),
    r"\btime\b": lambda m: say(f"The time is {datetime.now():%I:%M %p}"),
    r"\bshow\s+system\s+(info|details)\b": lambda m: launch("kitty --hold neofetch"),
    r"\bsystem\s+info\b": lambda m: launch("kitty --hold neofetch"),

    # ── Window Management ──
    r"\bfullscreen\b": lambda m: hyprctl("fullscreen"),
    r"\btoggle\s+fullscreen\b": lambda m: hyprctl("fullscreen"),
    r"\bminimize\b": lambda m: hyprctl("togglefloating"),
    r"\bmaximize\b": lambda m: hyprctl("togglefloating"),
    r"\bwindow\s+(left|right|up|down)\b": lambda m: hyprctl(f"movefocus {m.group(1)}"),
    r"\bmove\s+window\s+(left|right|up|down)\b": lambda m: hyprctl(f"movewindow {m.group(1)}"),
    r"\bwindow\s+float\b": lambda m: hyprctl("togglefloating"),
    r"\bwindow\s+tile\b": lambda m: hyprctl("togglefloating"),
    r"\bwindow\s+kill\b": lambda m: hyprctl("killactive"),
    r"\bwindow\s+close\b": lambda m: hyprctl("killactive"),

    # ── Wallpaper ──
    r"\bchange\s+wallpaper\b": lambda m: launch(os.path.expanduser("~/.local/bin/random_wallpaper.sh")),
    r"\bnew\s+wallpaper\b": lambda m: launch(os.path.expanduser("~/.local/bin/random_wallpaper.sh")),
    r"\bnext\s+wallpaper\b": lambda m: launch(os.path.expanduser("~/.local/bin/random_wallpaper.sh")),

    # ── System ──
    r"\bshutdown\b": lambda m: launch("systemctl poweroff"),
    r"\breboot\b": lambda m: launch("systemctl reboot"),
    r"\brestart\b": lambda m: launch("systemctl reboot"),

    # ── Quickshell / II IPC ──
    r"\bshow\s+(nepali|nepali\s+calendar)\b": lambda m: subprocess.run(["qs", "-c", "ii", "ipc", "call", "dateTime", "setNepali"]),
    r"\benglish\s+calendar\b": lambda m: subprocess.run(["qs", "-c", "ii", "ipc", "call", "dateTime", "setEnglish"]),
    r"\bopen\s+(ai|a\.?i\.?|ai\s+assistant)\b": lambda m: subprocess.run(["qs", "-c", "ii", "ipc", "call", "sidebarLeft", "open"]),
    r"\btoggle\s+(ai|a\.?i\.?|ai\s+assistant)\b": lambda m: subprocess.run(["qs", "-c", "ii", "ipc", "call", "sidebarLeft", "toggle"]),
    r"\bclose\s+(ai\s+assistant)\b": lambda m: subprocess.run(["qs", "-c", "ii", "ipc", "call", "sidebarLeft", "close"]),
    r"\bshow\s+(ai|a\.?i\.?|ai\s+assistant)\b": lambda m: subprocess.run(["qs", "-c", "ii", "ipc", "call", "sidebarLeft", "open"]),
    r"\b(toggle|show|hide)\s+bar\b": lambda m: subprocess.run(["qs", "-c", "ii", "ipc", "call", "bar", "toggle"]),
    r"\b(top|status)\s+bar\b": lambda m: subprocess.run(["qs", "-c", "ii", "ipc", "call", "bar", "toggle"]),

    # ── Notifications ──
    r"\b(dismiss|close|clear|delete)\s+(the\s+)?(notification|notifications)\b": lambda m: "__silent__",

    # ── Google search ──
    r"\bgoogle\s+(.+)\b": lambda m: launch(f"{BROWSER} https://duckduckgo.com/?q={m.group(1).replace(' ', '+')}"),
    r"\bsearch\s+up\s+(.+)\b": lambda m: launch(f"{BROWSER} https://duckduckgo.com/?q={m.group(1).replace(' ', '+')}"),
    r"\blook\s+up\s+(.+)\b": lambda m: launch(f"{BROWSER} https://duckduckgo.com/?q={m.group(1).replace(' ', '+')}"),
    r"\bwhat\s+is\s+(.+)\b": lambda m: launch(f"{BROWSER} https://duckduckgo.com/?q={m.group(1).replace(' ', '+')}"),
    r"\bwho\s+is\s+(.+)\b": lambda m: launch(f"{BROWSER} https://duckduckgo.com/?q={m.group(1).replace(' ', '+')}"),
    r"\btell\s+me\s+about\s+(.+)\b": lambda m: launch(f"{BROWSER} https://duckduckgo.com/?q={m.group(1).replace(' ', '+')}"),
    r"\bdefine\s+(.+)\b": lambda m: launch(f"{BROWSER} https://duckduckgo.com/?q=define+{m.group(1).replace(' ', '+')}"),
    r"\bmeaning\s+of\s+(.+)\b": lambda m: launch(f"{BROWSER} https://duckduckgo.com/?q=define+{m.group(1).replace(' ', '+')}"),

    # ── Calculation (offline) ──
    r"\bcalculate\s+(.+)\b": lambda m: say(str(eval(m.group(1), {"__builtins__": {}}, {"abs": abs, "min": min, "max": max, "sum": sum, "round": round, "int": int, "float": float, "pow": pow}))),

    # ── Keyboard / Mouse (GUI automation) ──
    r"\bpress\s+enter\b": lambda m: subprocess.run(["wtype", "-k", "Return"], capture_output=True),
    r"\bpress\s+tab\b": lambda m: subprocess.run(["wtype", "-k", "Tab"], capture_output=True),
    r"\bpress\s+space\b": lambda m: subprocess.run(["wtype", "-k", "Space"], capture_output=True),
    r"\bpress\s+escape\b": lambda m: subprocess.run(["wtype", "-k", "Escape"], capture_output=True),
    r"\bpress\s+(.+)\b": lambda m: subprocess.run(["wtype", "-k", m.group(1).capitalize()], capture_output=True),
    r"\bscroll\s+down\b": lambda m: subprocess.run(["ydotool", "click", "--repeat", "3", "5"], capture_output=True),
    r"\bscroll\s+up\b": lambda m: subprocess.run(["ydotool", "click", "--repeat", "3", "4"], capture_output=True),
    r"\bclick\b": lambda m: subprocess.run(["ydotool", "click", "1"], capture_output=True),
    r"\bright.?click\b": lambda m: subprocess.run(["ydotool", "click", "3"], capture_output=True),

    # ── Speak / Read aloud (before hello/hi to avoid conflict) ──
    r"\bsay\s+(.+)\b": lambda m: say(m.group(1)),
    r"\brepeat\s+(.+)\b": lambda m: say(m.group(1)),
    r"\bread\s+(.+)\b": lambda m: say(m.group(1)),
    r"\bspeak\s+(.+)\b": lambda m: say(m.group(1)),

    # ── Jarvis Self ──
    r"\bwhat\s+can\s+you\s+do\b": lambda m: notify(
        "I can: open apps, switch workspaces, screenshots, lock screen, "
        "control music/volume/brightness, show time/system info, "
        "change wallpaper, shutdown, and more."),
    r"\bhello\b": lambda m: [say("Hello. Jarvis online."), notify("Hello. Jarvis online.")],
    r"\bhi\b": lambda m: [say("Hello. Jarvis online."), notify("Hello. Jarvis online.")],
    r"\bhow\s+are\s+you\b": lambda m: say("I am functioning perfectly."),
    r"\bhelp\b": lambda m: notify(
        "Apps, windows, workspaces, media, volume, brightness, "
        "screenshot, lock, time, AI, toggle bar, shutdown"),
}

# ── Websites mapped to browser URLs ────────────────────────────────────
BROWSER = "opera"
WEBSITES = {
    "facebook": "https://facebook.com",
    "whatsapp": "https://web.whatsapp.com",
    "youtube": "https://youtube.com",
    "gmail": "https://mail.google.com",
    "mail": "https://mail.google.com",
    "email": "https://mail.google.com",
    "google": "https://google.com",
    "reddit": "https://reddit.com",
    "github": "https://github.com",
    "twitter": "https://x.com",
}

# ── Fallback: open any app ─────────────────────────────────────────────
FALLBACK_APPS = {
    "kitty": "kitty", "terminal": "kitty", "term": "kitty",
    "browser": "opera", "firefox": "firefox", "chrome": "google-chrome-stable",
    "upira": "opera", "upeera": "opera", "opera": "opera",
    "files": "dolphin", "dolphin": "dolphin", "thunar": "thunar",
    "code": "code", "nvim": "kitty -e nvim", "neovim": "kitty -e nvim",
    "opencode": "oc", "oc": "oc",
    "discord": "discord", "telegram": "telegram-desktop",
    "settings": "gnome-control-center", "setting": "gnome-control-center",
    "calculator": "qalculate-gtk", "calc": "qalculate-gtk",
    "calendar": "gnome-calendar", "notes": "gnome-notes",
    "music": "opera", "player": "opera",
    "spotify": "spotify", "steam": "steam",
    "paint": "pinta", "gimp": "gimp",
    "documents": "dolphin",
    "terminal": "kitty",
}

# ── Parse & Execute ────────────────────────────────────────────────────

def execute(text, dry_run=False):
    text = text.lower().strip()
    if not text:
        return

    # Split multi-part commands ("and", "then", comma)
    parts = re.split(r'\s+(and|then)\s+|,\s*', text)
    parts = [p.strip() for p in parts if p.strip() and p.strip() not in ('and', 'then')]

    for part in parts:
        _execute_one(part, dry_run)

def _execute_one(text, dry_run):
    for pattern, action in COMMANDS.items():
        m = re.search(pattern, text)
        if m:
            if dry_run:
                print(f"[DRY RUN] Would execute: {pattern}")
            else:
                try:
                    result = action(m)
                    if result != "__silent__":
                        notify(f"✅ {text}")
                except Exception as e:
                    notify(f"❌ {e}")
            return

    # Fallback: try "open X" or "launch X"
    for keyword in ["open ", "launch ", "start ", "run "]:
        if keyword in text:
            rest = text.split(keyword, 1)[-1].strip().strip(".,")
            app = re.split(r'\s+(and|then)\s+', rest)[0].strip().strip(".,")
            if _open_app(app, dry_run):
                return

    # Fallback: bare single-word app/website name (no open/launch keyword)
    words = text.strip(".,").split()
    if len(words) == 1 and (words[0] in WEBSITES or words[0] in FALLBACK_APPS):
        if _open_app(words[0], dry_run):
            return

    if dry_run:
        print(f"[DRY RUN] Unknown command: {text}")
    else:
        notify(f"🤖 I don't know how to '{text}'. Say 'help' for ideas.")

def _open_app(app, dry_run):
    if app in WEBSITES:
        url = WEBSITES[app]
        if dry_run:
            print(f"[DRY RUN] Would open: {BROWSER} {url}")
            return True
        launch(f"{BROWSER} {url}")
        notify(f"✅ Opening {app}")
        return True
    mapped = FALLBACK_APPS.get(app, app)
    if dry_run:
        print(f"[DRY RUN] Would launch: {mapped}")
        return True
    launch(mapped)
    if mapped == app and app not in FALLBACK_APPS:
        notify(f"🔍 Trying to open '{app}'")
    else:
        notify(f"✅ Opening {app}")
    return True

if __name__ == "__main__":
    dry_run = "--dry-run" in sys.argv
    args = [a for a in sys.argv[1:] if not a.startswith("--")]
    text = args[0] if args else ""
    execute(text, dry_run=dry_run)
