"""Streaming TTS using Piper — fast, local, neural. Fully interruptible."""
import os, subprocess, threading, time

PIPER = "/home/Jeevan/.local/share/jarvis-env/bin/piper"
VOICE_MODEL = os.path.expanduser("~/.local/share/piper-voices/en_US-amy-medium.onnx")
VOICE_CONFIG = VOICE_MODEL + ".json"

_process = None
_lock = threading.Lock()

def is_speaking():
    global _process
    return _process is not None and _process.poll() is None

def stop():
    global _process
    with _lock:
        if _process and _process.poll() is None:
            _process.terminate()
            try: _process.wait(timeout=2)
            except: _process.kill()
            _process = None
    subprocess.run(["pkill", "-f", "aplay.*22050"], capture_output=True)
    subprocess.run(["pkill", "-f", "piper.*en_US"], capture_output=True)

def speak(text, voice_model=VOICE_MODEL, voice_config=VOICE_CONFIG):
    global _process
    if not os.path.exists(voice_model):
        print(f"Voice model not found: {voice_model}")
        return
    stop()
    with _lock:
        try:
            piper_proc = subprocess.Popen(
                [PIPER, "-m", voice_model, "-c", voice_config, "--output-raw"],
                stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.DEVNULL
            )
            piper_proc.stdin.write(text.encode("utf-8"))
            piper_proc.stdin.close()

            aplay_proc = subprocess.Popen(
                ["aplay", "-r", "22050", "-f", "S16_LE", "-c", "1", "-t", "raw"],
                stdin=piper_proc.stdout, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL
            )
            piper_proc.stdout.close()
            _process = aplay_proc
        except Exception as e:
            print(f"TTS error: {e}")
            _process = None
