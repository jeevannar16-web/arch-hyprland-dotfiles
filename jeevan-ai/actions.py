#!/usr/bin/env python3
"""Parse natural language commands and execute system actions."""
import subprocess
import re
import shlex
import sys
import os
import time
from datetime import datetime
from urllib.parse import quote
try: import status
except: status = type('status', (), {'set': staticmethod(lambda s, d='': None)})()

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

# ─── Password Storage ──────────────────────────────────────────────────
PASSWORD_FILE = os.path.expanduser("~/.config/jeevan-ai/.pwd")

def _save_password(pwd):
    pwd = pwd.strip().strip(".,!?")
    with open(PASSWORD_FILE, "w") as f:
        f.write(pwd)
    os.chmod(PASSWORD_FILE, 0o600)
    notify("Password saved securely.")

def _type_password():
    if os.path.exists(PASSWORD_FILE):
        with open(PASSWORD_FILE) as f:
            pwd = f.read().strip()
        if pwd:
            subprocess.run(["wtype", pwd], capture_output=True)
            notify("Password typed.")
            return
    notify("No password saved. Say 'my password is ...' first.")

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

    # ── Password ──
    r"\bmy\s+password\s+is\s+(.+)\b": lambda m: _save_password(m.group(1)),
    r"\bpassword\s+is\s+(.+)\b": lambda m: _save_password(m.group(1)),
    r"\btype\s+password\b": lambda m: _type_password(),
    r"\benter\s+password\b": lambda m: _type_password(),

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
    status.set("executing", text[:80])

    # Split multi-part commands ("and", "then", comma)
    parts = re.split(r'\s+(and|then)\s+|,\s*', text)
    parts = [p.strip() for p in parts if p.strip() and p.strip() not in ('and', 'then')]

    for part in parts:
        _execute_one(part, dry_run)
    status.set("idle")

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

# ── Web search ──
def search_web(query):
    try:
        from ddgs import DDGS
        with DDGS() as ddgs:
            results = ddgs.text(query, max_results=3)
            if results: return "\n".join(f"- {r.get('title', '')}: {r.get('body', '')}" for r in results)
            return "No results found."
    except Exception as e: return f"Search failed: {e}"

# ── Exec action for AI agent ──
def exec_action(cmd):
    cmd = cmd.strip()
    try:
        if cmd.startswith("open"):
            app = cmd[5:].strip() if cmd.startswith("open ") else cmd[4:].strip()
            sites = {"facebook": "https://www.facebook.com", "youtube": "https://www.youtube.com", "google": "https://www.google.com", "instagram": "https://www.instagram.com", "twitter": "https://x.com", "reddit": "https://www.reddit.com", "github": "https://github.com"}
            if app in sites:
                from browser_agent import get_browser
                b = get_browser()
                b.goto(sites[app])
                return f"Opened {app}"
            app_map = {"browser": "opera", "terminal": "kitty", "files": "dolphin",
                       "code": "code", "discord": "discord", "spotify": "spotify",
                       "settings": "gnome-control-center", "calculator": "qalculate-gtk"}
            mapped = app_map.get(app, app)
            subprocess.Popen(mapped, shell=True, start_new_session=True, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
            return f"Opening {mapped}"
        if cmd.startswith("type "): subprocess.run(["wtype", cmd[5:].strip()], capture_output=True); return "Typed"
        if cmd.startswith("press "): subprocess.run(["wtype", "-k", cmd[6:].strip().capitalize()], capture_output=True); return "Pressed"
        if "volume up" in cmd: subprocess.run(["pactl", "set-sink-volume", "@DEFAULT_SINK@", "+10%"], capture_output=True); return "Volume up"
        if "volume down" in cmd: subprocess.run(["pactl", "set-sink-volume", "@DEFAULT_SINK@", "-10%"], capture_output=True); return "Volume down"
        if "brightness up" in cmd: subprocess.run(["brightnessctl", "s", "+10%"], capture_output=True); return "Brightness up"
        if "brightness down" in cmd: subprocess.run(["brightnessctl", "s", "10%-"], capture_output=True); return "Brightness down"
        if "screenshot" in cmd: subprocess.Popen("grim -g \"$(slurp)\" ~/Pictures/sc_$(date +%s).png", shell=True); return "Screenshot"
        if "unlock" in cmd:
            pw = os.environ.get("JARVIS_PASSWORD", "")
            if pw: subprocess.run(["wtype", "-k", "Space"], capture_output=True); time.sleep(0.3); subprocess.run(["wtype", pw], capture_output=True); subprocess.run(["wtype", "-k", "Return"], capture_output=True); return "Unlocking"
            return "No password"
        if "lock" in cmd: subprocess.run(["loginctl", "lock-session"], capture_output=True); return "Locking"
        if "bluetooth" in cmd or "bt" in cmd:
            if "on" in cmd: subprocess.run(["bluetoothctl", "power", "on"], capture_output=True); return "BT on"
            if "off" in cmd: subprocess.run(["bluetoothctl", "power", "off"], capture_output=True); return "BT off"
            if "scan" in cmd: subprocess.run(["bluetoothctl", "scan", "on"], capture_output=True, timeout=5); subprocess.run(["bluetoothctl", "scan", "off"], capture_output=True); return "Scanned"
            if "list" in cmd: r = subprocess.run(["bluetoothctl", "devices"], capture_output=True, text=True); return r.stdout.strip() or "No devices"
            if "connect" in cmd:
                parts = cmd.split()
                if len(parts) > 1:
                    name = " ".join(parts[1:])
                    r = subprocess.run(["bluetoothctl", "devices"], capture_output=True, text=True)
                    for line in r.stdout.strip().split("\n"):
                        if name.lower() in line.lower():
                            subprocess.run(["bluetoothctl", "connect", line.split()[1]], capture_output=True, timeout=15)
                            return f"Connecting {name}"
                    return f"{name} not found"
        if "close" in cmd: subprocess.run(["hyprctl", "dispatch", "killactive", ""], capture_output=True); return "Closed"
        if "scroll up" in cmd: subprocess.run(["ydotool", "click", "4"], capture_output=True); return "Scroll up"
        if "scroll down" in cmd: subprocess.run(["ydotool", "click", "5"], capture_output=True); return "Scroll down"
        if cmd.strip().lower() == "click": subprocess.run(["ydotool", "click", "1"], capture_output=True); return "Click"
        if "notify" in cmd:
            msg = cmd.replace("notify", "").strip()
            if msg: subprocess.run(["notify-send", "-t", "5000", "Jeevan AI", msg], capture_output=True); return f"Notified: {msg}"
        if "write" in cmd:
            parts = cmd.split(maxsplit=2)
            if len(parts) >= 3:
                path = os.path.expanduser(parts[1]); content = parts[2]
                os.makedirs(os.path.dirname(path), exist_ok=True)
                with open(path, "w") as f: f.write(content)
                return f"Written to {path}"
        if "delete" in cmd or "remove" in cmd:
            parts = cmd.split()
            if len(parts) >= 2:
                path = os.path.expanduser(parts[-1])
                if os.path.isfile(path): os.remove(path); return f"Deleted {path}"
                if os.path.isdir(path): os.rmdir(path); return f"Removed {path}"
        if "list" in cmd:
            parts = cmd.split()
            path = os.path.expanduser(parts[-1]) if len(parts) > 1 else "."
            if os.path.isdir(path): return f"Files: {', '.join(os.listdir(path)[:20])}"
        if "read" in cmd:
            parts = cmd.split()
            if len(parts) >= 2:
                path = os.path.expanduser(parts[-1])
                if os.path.isfile(path):
                    with open(path) as f: return f"Content:\n{f.read()[:500]}"
        if "wifi" in cmd or "network" in cmd:
            if "on" in cmd: subprocess.run(["nmcli", "radio", "wifi", "on"], capture_output=True); return "WiFi on"
            if "off" in cmd: subprocess.run(["nmcli", "radio", "wifi", "off"], capture_output=True); return "WiFi off"
            if "status" in cmd or "info" in cmd:
                r = subprocess.run(["nmcli", "-t", "-f", "DEVICE,TYPE,STATE", "device"], capture_output=True, text=True)
                return f"Network: {r.stdout.strip()}"
            if "scan" in cmd or "list" in cmd:
                r = subprocess.run(["nmcli", "-t", "-f", "SSID,SIGNAL,SECURITY", "device", "wifi", "list"], capture_output=True, text=True, timeout=10)
                return r.stdout.strip()[:500] or "No networks"
        if "install" in cmd:
            pkg = cmd.split()[-1]
            subprocess.Popen(["kitty", "--", "bash", "-c", f"paru -S {pkg}"], start_new_session=True); return f"Installing {pkg}"
        if "remove" in cmd or "uninstall" in cmd:
            pkg = cmd.split()[-1]
            subprocess.Popen(["kitty", "--", "bash", "-c", f"paru -R {pkg}"], start_new_session=True); return f"Removing {pkg}"
        if "update" in cmd or "upgrade" in cmd:
            subprocess.Popen(["kitty", "--", "bash", "-c", "paru -Syu"], start_new_session=True); return "Updating"
        if "clipboard" in cmd or "copy" in cmd:
            text = cmd.replace("copy", "").replace("clipboard", "").strip()
            if text: subprocess.run(["wl-copy"], input=text.encode(), capture_output=True); return "Copied"
        if "paste" in cmd:
            r = subprocess.run(["wl-paste"], capture_output=True); return f"Clipboard: {r.stdout.decode().strip()[:100]}"
        if "workspace" in cmd or "window" in cmd:
            if "switch" in cmd or "go" in cmd:
                num = cmd.split()[-1]
                if num.isdigit(): subprocess.run(["hyprctl", "dispatch", "workspace", num], capture_output=True); return f"Workspace {num}"
            if "list" in cmd:
                r = subprocess.run(["hyprctl", "workspaces"], capture_output=True, text=True); return f"Workspaces:\n{r.stdout[:300]}"
        # ── Messaging (safe — opens app with pre-filled message, user hits send) ──
        if "whatsapp" in cmd.lower() or "wa" in cmd.lower():
            import re as _re
            phone = _re.search(r"(?:to|for|at)\s*\+?(\d[\d\s\-]{7,})", cmd)
            msg = _re.search(r"(?:say|text|message|saying)\s*(.+?)(?:\s*$)", cmd, _re.I)
            if phone:
                num = phone.group(1).replace(" ", "").replace("-", "")
                text = msg.group(1) if msg else ""
                from urllib.parse import quote
                url = f"https://wa.me/{num}?text={quote(text)}"
                subprocess.Popen(["opera", url], start_new_session=True)
                return f"Opening WhatsApp to {num}"
            return "Need a phone number"
        if "telegram" in cmd.lower() or "tg" in cmd.lower():
            import re as _re
            user = _re.search(r"(?:to|for|@)\s*@?(\w+)", cmd)
            msg = _re.search(r"(?:say|text|message|saying)\s*(.+?)(?:\s*$)", cmd, _re.I)
            if user:
                text = msg.group(1) if msg else ""
                from urllib.parse import quote
                url = f"https://t.me/{user.group(1)}?text={quote(text)}"
                subprocess.Popen(["opera", url], start_new_session=True)
                return f"Opening Telegram to @{user.group(1)}"
            return "Need a username"
        if "email" in cmd.lower() or "mail" in cmd.lower():
            import re as _re
            addr = _re.search(r"(?:to|at)\s*([\w\.\-]+@[\w\.\-]+\.\w+)", cmd)
            subject = _re.search(r"(?:subject|about|regarding)\s*[\"'](.+?)[\"']", cmd, _re.I)
            body = _re.search(r"(?:say|body|content)\s*(.+?)(?:\s*$)", cmd, _re.I)
            if addr:
                to = addr.group(1)
                subj = quote(subject.group(1)) if subject else ""
                body_text = quote(body.group(1)) if body else ""
                url = f"mailto:{to}?subject={subj}&body={body_text}"
                subprocess.Popen(["xdg-open", url], start_new_session=True)
                return f"Opening email to {to}"
            return "Need an email address"
        # ── Code execution (Python) — check before terminal ──
        if "```" in cmd:
            import re as _re, tempfile
            code_block = _re.search(r"```(?:python)?\s*\n(.+?)\n```", cmd, _re.DOTALL)
            if code_block:
                code = code_block.group(1)
                tmp = tempfile.NamedTemporaryFile(suffix=".py", mode="w", delete=False)
                tmp.write(code)
                tmp.close()
                try:
                    r = subprocess.run(["python3", tmp.name], capture_output=True, text=True, timeout=15)
                    os.unlink(tmp.name)
                    out = r.stdout.strip()[:500]
                    err = r.stderr.strip()[:200]
                    return f"Result: {out}" + (f"\nError: {err}" if err else "")
                except subprocess.TimeoutExpired:
                    os.unlink(tmp.name)
                    return "Code timed out (15s)"
                except Exception as e:
                    os.unlink(tmp.name)
                    return f"Code error: {e}"
        # ── Terminal command execution ──
        if "run" in cmd.lower() or "execute" in cmd.lower() or "terminal" in cmd.lower():
            import re as _re
            shell_cmd = _re.sub(r"^(run|execute|terminal)\s*", "", cmd, flags=_re.I).strip()
            if shell_cmd:
                try:
                    r = subprocess.run(shell_cmd, shell=True, capture_output=True, text=True, timeout=30)
                    out = r.stdout.strip()[:500]
                    err = r.stderr.strip()[:200]
                    return f"Output: {out}" + (f"\nError: {err}" if err else "")
                except subprocess.TimeoutExpired:
                    return "Command timed out (30s)"
                except Exception as e:
                    return f"Command failed: {e}"
            return "No command to run"
        # ── Screenshot OCR ──
        if "screenshot" in cmd.lower() and ("read" in cmd.lower() or "ocr" in cmd.lower() or "text" in cmd.lower()):
            ss_path = f"/tmp/jeevan_ss_{int(time.time())}.png"
            subprocess.run(["grim", "-g", "$(slurp)", ss_path], shell=True, capture_output=True, timeout=10)
            if os.path.exists(ss_path):
                try:
                    r = subprocess.run(["tesseract", ss_path, "stdout"], capture_output=True, text=True, timeout=15)
                    os.unlink(ss_path)
                    text_out = r.stdout.strip()[:500]
                    return f"Screen text: {text_out}" if text_out else "No text found"
                except:
                    os.unlink(ss_path)
                    return "OCR failed — install tesseract: paru -S tesseract"
            return "Screenshot cancelled"
        # ── System info ──
        if "system" in cmd.lower() or "disk" in cmd.lower() or "cpu" in cmd.lower() or "memory" in cmd.lower() or "ram" in cmd.lower():
            import shutil
            info = []
            disk = shutil.disk_usage("/")
            info.append(f"Disk: {disk.used//(1024**3)}GB/{disk.total//(1024**3)}GB ({disk.free//(1024**3)}GB free)")
            try:
                r = subprocess.run(["free", "-h"], capture_output=True, text=True)
                info.append(f"RAM:\n{r.stdout.strip()}")
            except: pass
            try:
                r = subprocess.run(["top", "-bn1", "|", "head", "-5"], shell=True, capture_output=True, text=True, timeout=5)
                info.append(f"CPU:\n{r.stdout.strip()}")
            except: pass
            try:
                r = subprocess.run(["uptime", "-p"], capture_output=True, text=True)
                info.append(f"Uptime: {r.stdout.strip()}")
            except: pass
            return "\n".join(info)
        # ── Browser agent ──
        if any(w in cmd.lower() for w in ["browser", "click", "scroll", "search for", "search google", "navigate", "go back", "go forward", "refresh page", "type in", "open "]):
            from browser_agent import get_browser, close_browser
            from urllib.parse import quote as _quote
            b = get_browser()
            lower = cmd.lower()
            if "close browser" in lower or "close tab" in lower:
                close_browser()
                return "Browser closed"
            if "search for" in lower or "search google" in lower:
                query = re.sub(r"(?i)(search for|search google|google)\s*", "", cmd, count=1).strip()
                b.goto(f"https://www.google.com/search?q={_quote(query)}")
                return f"Searching Google for: {query}"
            if "open" in lower and ("facebook" in lower or "youtube" in lower or "google" in lower or "instagram" in lower or "twitter" in lower or "x.com" in lower or "reddit" in lower or "github" in lower or ".com" in lower):
                sites = {"facebook": "https://www.facebook.com", "youtube": "https://www.youtube.com", "google": "https://www.google.com", "instagram": "https://www.instagram.com", "twitter": "https://x.com", "reddit": "https://www.reddit.com", "github": "https://github.com"}
                for name, url in sites.items():
                    if name in lower:
                        b.goto(url)
                        return f"Opened {name}"
                m = re.search(r"https?://\S+", cmd)
                if m:
                    b.goto(m.group(0))
                    return f"Opened {m.group(0)}"
                return "Site not recognized"
                m = re.search(r"https?://\S+", cmd)
                if m:
                    b.goto(m.group(0))
                    return f"Opened {m.group(0)}"
                return "Site not recognized"
            if "click" in lower:
                text_match = re.search(r"click\s+(?:on\s+)?['\"]?(.+?)['\"]?\s*$", cmd, re.I)
                if text_match:
                    b.click(text=text_match.group(1))
                    return f"Clicked: {text_match.group(1)}"
                return "What to click?"
            if "type" in lower:
                text_match = re.search(r"type\s+(.+?)$", cmd, re.I)
                if text_match:
                    b.type(text_match.group(1))
                    return f"Typed: {text_match.group(1)[:50]}"
                return "What to type?"
            if "scroll" in lower:
                b.scroll()
                return "Scrolled"
            if "go back" in lower:
                b.press("Escape")
                return "Went back"
            if "refresh" in lower:
                b.press("F5")
                return "Refreshed"
    except Exception as e: return f"Action failed: {e}"
    return None

if __name__ == "__main__":
    dry_run = "--dry-run" in sys.argv
    args = [a for a in sys.argv[1:] if not a.startswith("--")]
    text = args[0] if args else ""
    execute(text, dry_run=dry_run)
