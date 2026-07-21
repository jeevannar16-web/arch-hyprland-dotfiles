"""Persistent browser agent — controls Opera via keyboard shortcuts (ydotool)."""
import os, re, json, subprocess, time

def _keypress(key):
    subprocess.run(["ydotool", "key", key], capture_output=True)

def _type(text):
    subprocess.run(["ydotool", "type", text], capture_output=True)

def _find_opera_window():
    """Find and focus the Opera window."""
    r = subprocess.run(["hyprctl", "clients", "-j"], capture_output=True, text=True)
    try:
        import json as _json
        clients = _json.loads(r.stdout)
        for c in clients:
            if "opera" in c.get("class", "").lower() or "opera" in c.get("title", "").lower():
                addr = c.get("address", "")
                if addr:
                    subprocess.run(["hyprctl", "dispatch", "focuswindow", f"address:{addr}"], capture_output=True)
                    return True
    except:
        pass
    return False

class BrowserAgent:
    def __init__(self):
        self._current_url = ""

    def goto(self, url):
        _find_opera_window()
        time.sleep(0.3)
        _keypress("KEY_LEFTCTRL+KEY_L")
        time.sleep(0.2)
        _type(url)
        time.sleep(0.2)
        _keypress("KEY_ENTER")
        self._current_url = url
        return {"ok": True, "title": url}

    def click(self, text=None, selector=None):
        # Use Ctrl+F to find text, then Tab to navigate
        if text:
            _find_opera_window()
            time.sleep(0.3)
            _keypress("KEY_LEFTCTRL+KEY_F")
            time.sleep(0.3)
            _type(text)
            time.sleep(0.5)
            _keypress("KEY_ESCAPE")
            time.sleep(0.2)
            # We can't precisely click, so just press Enter (might activate the found link)
            _keypress("KEY_ENTER")
        return {"ok": True}

    def type(self, text, selector=None):
        _find_opera_window()
        time.sleep(0.3)
        _type(text)
        return {"ok": True}

    def press(self, key):
        key_map = {"enter": "KEY_ENTER", "escape": "KEY_ESCAPE", "f5": "KEY_F5",
                   "back": "KEY_BACKSPACE", "space": "KEY_SPACE",
                   "tab": "KEY_TAB", "up": "KEY_UP", "down": "KEY_DOWN",
                   "left": "KEY_LEFT", "right": "KEY_RIGHT"}
        k = key_map.get(key.lower(), key.upper() if len(key) == 1 else key)
        _find_opera_window()
        time.sleep(0.3)
        _keypress(k)
        return {"ok": True}

    def scroll(self, x=0, y=300):
        _find_opera_window()
        time.sleep(0.3)
        subprocess.run(["ydotool", "click", "--repeat", str(max(1, y//50)), "5"], capture_output=True)
        return {"ok": True}

    def screenshot(self, path="/tmp/jeevan_browser.png"):
        subprocess.run(["grim", "-g", "$(slurp)", path], shell=True, capture_output=True, timeout=10)
        if os.path.exists(path):
            return {"ok": True, "path": path}
        return {"ok": False, "error": "screenshot cancelled"}

    def get_text(self):
        return {"ok": True, "text": "Text extraction not available via keyboard control"}

    def close(self):
        pass

_browser_agent = None

def get_browser():
    global _browser_agent
    if _browser_agent is None:
        _browser_agent = BrowserAgent()
    return _browser_agent

def close_browser():
    global _browser_agent
    _browser_agent = None
