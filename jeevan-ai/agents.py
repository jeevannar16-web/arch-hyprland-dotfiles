"""Multi-agent system with intent classification."""
import os, sys, re, json, subprocess, time

sys.path.insert(0, os.path.dirname(__file__))
from memory import get_all_facts, get_all_preferences, get_recent_conversations, save_conversation, learn_from_conversation

SYSTEM_PROMPT = """You are Jeevan AI, a powerful personal assistant. You are helpful, concise, and knowledgeable.

Respond naturally. For system control, use:
ACTION: <command>

Commands: open <app>, type <text>, press <key>, volume up/down, brightness up/down, screenshot, lock, unlock, close, scroll up/down, click
Bluetooth: bluetooth on/off, bluetooth scan, bluetooth list, bluetooth connect <name>
WiFi: wifi on/off, wifi scan, wifi status
Files: write <path> <content>, read <path>, delete <path>, list <dir>, notify <message>
Packages: install <pkg>, remove <pkg>, update
Clipboard: copy <text>, paste
Workspaces: workspace list, workspace switch <num>
Messaging: whatsapp <number> saying <message>, telegram <username> saying <message>, email <address> saying <message>
Terminal: run <shell command> — executes any bash command
Code: write Python code in ```python ... ``` blocks and I'll run it
Screenshot OCR: "screenshot and read text" — captures region and reads text via OCR
System info: "system info" or "disk space" or "cpu" or "ram" — shows disk, RAM, CPU, uptime
Browser: I can control your browser step by step. Examples:
  - "open facebook" / "open youtube" / "open google" / "open instagram"
  - "click Videos" / "click Reels" / "click on any visible text"
  - "type hello world" (types into focused field)
  - "scroll" / "go back" / "refresh"
  - "search for python tutorials" (opens Google search)
  - Chain commands: first "open facebook", then "click Videos", then "click Reels"
  - "close browser" to close the browser window

For information you don't know, use:
SEARCH: <query>

For remembering facts:
REMEMBER: <key> = <value>

User facts: {facts}
User preferences: {preferences}
"""

def ask_groq(text, history):
    import httpx
    CONFIG = os.path.expanduser("~/.config/jeevan-ai/env")
    GROQ_KEY = ""
    if os.path.exists(CONFIG):
        with open(CONFIG) as f:
            for line in f:
                line = line.strip()
                if line and not line.startswith("#") and "=" in line:
                    k, v = line.split("=", 1)
                    if v.startswith('"') and v.endswith('"'):
                        v = v[1:-1]
                    if k == "GROQ_API_KEY":
                        GROQ_KEY = v

    facts = get_all_facts()
    prefs = get_all_preferences()
    facts_str = "; ".join(f"{k}: {v['value']}" for k, v in facts.items()) if facts else "none"
    prefs_str = "; ".join(f"{k}: {v['value']}" for k, v in prefs.items()) if prefs else "none"

    messages = [{"role": "system", "content": SYSTEM_PROMPT.format(facts=facts_str, preferences=prefs_str)}]
    for h in history[-6:]: messages.append(h)
    messages.append({"role": "user", "content": text})

    try:
        from groq import Groq
        groq = Groq(api_key=GROQ_KEY)
        resp = groq.chat.completions.create(model="llama-3.1-8b-instant", messages=messages, temperature=0.3, max_tokens=500)
        return resp.choices[0].message.content
    except Exception as e:
        return ask_ollama(text, history)

def ask_ollama(text, history):
    import httpx
    facts = get_all_facts()
    prefs = get_all_preferences()
    facts_str = "; ".join(f"{k}: {v['value']}" for k, v in facts.items()) if facts else "none"
    prefs_str = "; ".join(f"{k}: {v['value']}" for k, v in prefs.items()) if prefs else "none"

    now = time.strftime("%I:%M %p, %A, %B %d, %Y")
    messages = [{"role": "system", "content": f"{SYSTEM_PROMPT.format(facts=facts_str, preferences=prefs_str)}\n\nCurrent time: {now}"}]
    for h in history[-6:]: messages.append(h)
    messages.append({"role": "user", "content": text})
    try:
        r = httpx.post("http://localhost:11434/api/chat",
            json={"model": "qwen2.5:1.5b", "messages": messages, "stream": False, "options": {"num_predict": 500}},
            timeout=60)
        return r.json()["message"]["content"]
    except Exception as e:
        return f"Error: {e}"

def process(text, history, model="groq"):
    learn_from_conversation(text, "")
    save_conversation("user", text)

    if model == "groq" or model == "online":
        reply = ask_groq(text, history)
    else:
        reply = ask_ollama(text, history)

    save_conversation("assistant", reply)

    m = re.search(r"REMEMBER:\s*(\w+)\s*=\s*(.+)", reply)
    if m:
        from memory import save_fact
        save_fact(m.group(1).strip(), m.group(2).strip())
        reply = re.sub(r"(?i)REMEMBER:\s*\w+\s*=\s*.+", "", reply).strip()

    return reply
