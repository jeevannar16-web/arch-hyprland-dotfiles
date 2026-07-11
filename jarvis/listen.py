#!/usr/bin/env python3
"""Record audio, stop early when silence detected, normalize."""
import sys
import wave
import numpy as np
import sounddevice as sd
import webrtcvad

SAMPLE_RATE = 16000
DEVICE_SR = 48000
MAX_DURATION = 6
SILENCE_TIMEOUT = 0.6  # stop after this much silence

def find_mic():
    for i, d in enumerate(sd.query_devices()):
        name = d['name'].lower()
        if d['max_input_channels'] > 1 and 'hw:0,6' in name:
            return i
    return None

def resample(audio, orig_sr, target_sr):
    dur = len(audio) / orig_sr
    target_len = int(dur * target_sr)
    return np.interp(
        np.linspace(0, len(audio) - 1, target_len),
        np.arange(len(audio)),
        audio
    ).astype(np.int16)

def record(output_path, max_duration=MAX_DURATION):
    device = find_mic()
    total_frames = int(DEVICE_SR * max_duration)
    chunk_ms = 30
    chunk_size = int(DEVICE_SR * chunk_ms / 1000)

    print(f"🎤 Speak now...")
    sys.stdout.flush()

    audio = sd.rec(total_frames, samplerate=DEVICE_SR, channels=1, dtype='int16', device=device)
    sd.wait()
    audio = audio.flatten()

    # Resample to 16kHz for VAD & Whisper
    if DEVICE_SR != SAMPLE_RATE:
        audio = resample(audio, DEVICE_SR, SAMPLE_RATE)

    peak = np.abs(audio).max()
    if peak < 30:
        print("⚠️  Too quiet")
        return False

    # VAD: find first speech and trim trailing silence
    vad = webrtcvad.Vad(1)
    frame_size = int(SAMPLE_RATE * 0.03)
    num_frames = len(audio) // frame_size
    flags = np.zeros(num_frames, dtype=bool)
    for i in range(num_frames):
        chunk = audio[i*frame_size:(i+1)*frame_size]
        flags[i] = vad.is_speech(chunk.tobytes(), SAMPLE_RATE)

    voiced = np.where(flags)[0]
    if len(voiced) == 0:
        print("⚠️  No voice detected")
        return False

    # Trim start
    start = max(0, voiced[0] - 3) * frame_size

    # Find end: last speech + short trailing buffer
    silence_frames = int(SILENCE_TIMEOUT / 0.03)
    last_speech = voiced[-1]
    end_frame = min(num_frames, last_speech + silence_frames)
    end = end_frame * frame_size

    audio = audio[start:end]

    # Normalize if too loud
    peak = np.abs(audio).max()
    if peak > 25000:
        audio = (audio.astype(float) / peak * 25000).astype(np.int16)

    with wave.open(output_path, "wb") as wf:
        wf.setnchannels(1)
        wf.setsampwidth(2)
        wf.setframerate(SAMPLE_RATE)
        wf.writeframes(audio.tobytes())

    dur = len(audio) / SAMPLE_RATE
    rms = np.sqrt(np.mean(audio.astype(float)**2))
    print(f"✅ {dur:.1f}s (RMS={rms:.0f}, max={peak:.0f})")
    return True

if __name__ == "__main__":
    path = sys.argv[1] if len(sys.argv) > 1 else "/tmp/jarvis_cmd.wav"
    sys.exit(0 if record(path) else 1)
