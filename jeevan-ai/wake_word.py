"""Wake word detection — 'Hey Jeevan' using openWakeWord."""
import os, sys, struct, threading, time
import numpy as np
import pyaudio
from openwakeword import Model as WakeModel

MODEL_DIR = os.path.join(os.path.dirname(__file__), "models")
os.makedirs(MODEL_DIR, exist_ok=True)

wake_model = None
def get_wake_model():
    global wake_model
    if wake_model is None:
        wake_model = WakeModel(wakeword_models_download_dir=MODEL_DIR)
    return wake_model

listening = False
callback = None
audio_stream = None
thread = None

def on_wake_word(cb):
    global callback
    callback = cb

def listen_loop():
    global listening, audio_stream
    model = get_wake_model()
    audio = pyaudio.PyAudio()
    try:
        audio_stream = audio.open(
            format=pyaudio.paInt16, channels=1, rate=16000,
            input=True, frames_per_buffer=1280
        )
        while listening:
            data = audio_stream.read(1280, exception_on_overflow=False)
            audio_array = np.frombuffer(data, dtype=np.int16).astype(np.float32) / 32768.0
            prediction = model.predict(audio_array)
            for ww_name, score in model.prediction.items():
                if score > 0.5:
                    if callback:
                        callback(ww_name, score)
                    time.sleep(2)
    except Exception as e:
        print(f"Wake word error: {e}")
    finally:
        if audio_stream:
            try: audio_stream.close()
            except: pass
        audio.terminate()

def start():
    global listening, thread
    if listening:
        return
    listening = True
    thread = threading.Thread(target=listen_loop, daemon=True)
    thread.start()

def stop():
    global listening
    listening = False
