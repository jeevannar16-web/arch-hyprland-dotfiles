#!/usr/bin/env python3
"""Jarvis AI one-shot: record → Groq Whisper → Groq Llama → notify. No TTS, no local model."""
import os, sys, re, subprocess, wave

CONFIG = os.path.expanduser("~/.config/jarvis/env")
if os.path.exists(CONFIG):
    with open(CONFIG) as f:
        for line in f:
            line = line.strip()
            if line and not line.startswith("#") and "=" in line:
                k, v = line.split("=", 1)
                if v.startswith('"') and v.endswith('"'):
                    v = v[1:-1]
                os.environ.setdefault(k, v)

GROQ_KEY = os.environ.get("GROQ_API_KEY", "")

if not GROQ_KEY:
    print("❌ GROQ_API_KEY not set in ~/.config/jarvis/env")
    sys.exit(1)

# Kill leftover ffplay from previous runs (they eat CPU)
subprocess.run(["pkill", "-f", "ffplay.*jarvis_tts"], capture_output=True)

import sounddevice as sd
import webrtcvad
import numpy as np
from groq import Groq

groq = Groq(api_key=GROQ_KEY)
RATE, CHUNK, SIL_MAX = 16000, 480, 6  # 6 chunks = ~180ms silence

def beep():
    """Quick terminal bell + desktop notification."""
    print("\a", end="", flush=True)
    subprocess.Popen(["notify-send", "Jarvis", "Listening..."],
                     stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)

def record(path):
    vad = webrtcvad.Vad(1)
    audio, silent, started = bytearray(), 0, False
    try:
        stream = sd.InputStream(samplerate=RATE, channels=1, dtype='int16',
                                device='hw:0,6', blocksize=CHUNK)
    except Exception as e:
        print(f"  Mic: {e}", file=sys.stderr)
        return False
    with stream:
        while True:
            frames, _ = stream.read(CHUNK)
            raw = frames.tobytes()
            if vad.is_speech(raw, RATE):
                silent, started = 0, True
            elif started:
                silent += 1
            if started:
                audio.extend(raw)
                if silent >= SIL_MAX:
                    break
    if not started or len(audio) < RATE * 0.1:
        return False
    arr = np.frombuffer(bytes(audio), dtype=np.int16).astype(np.float32) / 32768.0
    mx = np.abs(arr).max()
    if mx > 0: arr = arr / mx * 0.9
    with wave.open(path, 'wb') as w:
        w.setnchannels(1); w.setsampwidth(2); w.setframerate(RATE)
        w.writeframes((arr * 32768).astype(np.int16).tobytes())
    return True

SITES = dict(facebook="https://facebook.com", whatsapp="https://web.whatsapp.com",
             youtube="https://youtube.com", gmail="https://mail.google.com",
             google="https://google.com", instagram="https://instagram.com",
             github="https://github.com", reddit="https://reddit.com")

SKILLS = "\nIf action needed: ACTION: launch kitty | open facebook | type hello | press enter | volume up/down | brightness up/down | screenshot | lock | calculate 2+2"

SYSTEM_PROMPT = f"You are Jarvis. Understand Nepali + English. Respond in same language, under 10 words. Direct. No greetings.{SKILLS}"

def exec_action(cmd):
    c = cmd.strip().lower()
    if c.startswith("launch "):
        subprocess.Popen(cmd[7:].strip(), shell=True, start_new_session=True,
                         stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        return f"Opening {cmd[7:].strip().split()[0]}"
    if c.startswith("open "):
        site = c[5:].strip()
        url = SITES.get(site) or f"https://{site}.com"
        subprocess.Popen(["opera", url], start_new_session=True,
                         stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        return f"Opening {site}"
    if c.startswith("type "):
        subprocess.run(["wtype", cmd[5:].strip()], capture_output=True); return "Done"
    if c.startswith("press "):
        subprocess.run(["wtype", "-k", cmd[6:].strip().capitalize()], capture_output=True)
        return "Done"
    if "volume" in c:
        subprocess.run(["pactl", "set-sink-volume", "@DEFAULT_SINK@",
                        "+10%" if "up" in c else "-10%"], capture_output=True)
        return "Volume " + ("up" if "up" in c else "down")
    if "brightness" in c:
        subprocess.run(["brightnessctl", "s", "+10%" if "up" in c else "10%-"],
                       capture_output=True)
        return "Brightness " + ("up" if "up" in c else "down")
    if c in ("screenshot", "capture"):
        subprocess.Popen("grim -g \"$(slurp)\" ~/Pictures/sc_$(date +%s).png", shell=True)
        return "Screenshot"
    if c == "lock":
        subprocess.Popen("hyprlock", shell=True); return "Locking"
    if "scroll" in c:
        btn = "4" if "up" in c.split()[-1] else "5"
        subprocess.run(["ydotool", "click", btn], capture_output=True); return "Scroll"
    if c in ("click", "tap"):
        subprocess.run(["ydotool", "click", "1"], capture_output=True); return "Click"
    if c.startswith("close") or c.startswith("kill"):
        subprocess.run(["hyprctl", "dispatch", "killactive", ""], capture_output=True)
        return "Closed"
    return None

def main():
    beep()
    print("🎤 Listening...", end=" ", flush=True)
    if not record("/tmp/jarvis_ai.wav"):
        print("no speech"); return

    print("\n🧠 Transcribing...", end=" ", flush=True)
    try:
        with open("/tmp/jarvis_ai.wav", "rb") as f:
            resp = groq.audio.transcriptions.create(
                file=("audio.wav", f.read()),
                model="whisper-large-v3-turbo",
                language="ne",
            )
        text = resp.text.strip().lower()
    except Exception as e:
        print(f"fail: {e}"); return

    if not text: print("empty"); return
    print(f"\n  You: {text}", flush=True)

    if text in ("exit", "bye", "quit", "goodbye", "अलविदा"):
        print("  🤖 Bye!"); return

    print("  🧠 Thinking...", end=" ", flush=True)
    try:
        resp = groq.chat.completions.create(
            model="llama-3.1-8b-instant",
            messages=[{"role": "system", "content": SYSTEM_PROMPT},
                      {"role": "user", "content": text}],
            temperature=0.1, max_tokens=200,
        )
        reply = resp.choices[0].message.content
    except Exception as e:
        print(f"fail: {e}"); return

    m = re.search(r"(?i)ACTION:\s*(.+)", reply)
    if m:
        r2 = exec_action(m.group(1))
        if r2:
            spoken = re.sub(r"(?i)ACTION:\s*.+", "", reply).strip()
            reply = f"{spoken} {r2}".strip() if spoken else r2

    print(f"{reply}", flush=True)

    # Show notification instead of TTS
    subprocess.Popen(["notify-send", "-t", "3000", "Jarvis", reply],
                     stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    print("\a", end="", flush=True)  # beep done

if __name__ == "__main__":
    main()
