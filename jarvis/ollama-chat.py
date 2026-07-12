#!/usr/bin/env python3
import json
import sys
import subprocess
import urllib.request

model = sys.argv[1] if len(sys.argv) > 1 else "qwen2.5-coder:1.5b"

# Check if server is running
try:
    urllib.request.urlopen("http://localhost:11434/api/tags")
except:
    subprocess.run(["notify-send", "Ollama", "Server not running. Starting..."])
    subprocess.run(["systemctl", "--user", "start", "ollama.service"])
    import time
    time.sleep(2)

print(f"=== Ollama Chat: {model} ===")
print("Type your message (Ctrl+D to exit)")
print()

while True:
    try:
        inp = input("> ")
    except EOFError:
        break
    if not inp:
        continue

    data = json.dumps({"model": model, "prompt": inp, "stream": False}).encode()
    req = urllib.request.Request(
        "http://localhost:11434/api/generate",
        data=data,
        headers={"Content-Type": "application/json"},
    )
    try:
        resp = json.loads(urllib.request.urlopen(req).read())
        print()
        print(resp.get("response", json.dumps(resp, indent=2)))
        print()
    except Exception as e:
        print(f"Error: {e}")
