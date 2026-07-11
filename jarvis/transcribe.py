#!/usr/bin/env python3
"""Transcribe audio file to text using faster-whisper."""
import sys
import os
from faster_whisper import WhisperModel

MODEL_DIR = os.path.expanduser("~/.config/jarvis/models")

def transcribe(audio_path):
    os.makedirs(MODEL_DIR, exist_ok=True)
    model = WhisperModel("tiny", device="cpu", compute_type="int8", download_root=MODEL_DIR)
    segments, info = model.transcribe(audio_path, beam_size=1, language="en")
    text = " ".join(seg.text.strip() for seg in segments)
    return text.strip().lower()

if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Usage: transcribe.py <audio.wav>", file=sys.stderr)
        sys.exit(1)
    result = transcribe(sys.argv[1])
    print(result)
