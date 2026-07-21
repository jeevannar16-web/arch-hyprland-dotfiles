#!/home/Jeevan/.local/share/jarvis-env/bin/python3
"""Jeevan AI — Wake word, streaming TTS, memory, multi-agent, beautiful UI. All free, all local."""
import os, sys, re, subprocess, asyncio, json, time, warnings, base64, threading
warnings.filterwarnings("ignore")
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from fastapi import FastAPI, WebSocket, WebSocketDisconnect
from fastapi.staticfiles import StaticFiles
from fastapi.responses import HTMLResponse
import uvicorn

import agents
import actions
import tts as jeevan_tts
from memory import load_json, save_json, DATA_DIR
from faster_whisper import WhisperModel
try:
    import wake_word
    HAS_WAKE = True
except:
    HAS_WAKE = False

app = FastAPI()
static_dir = os.path.join(os.path.dirname(__file__), "static")
app.mount("/static", StaticFiles(directory=static_dir), name="static")

connected_clients = set()
processing_lock = asyncio.Lock()
stop_requested = False
current_model = "groq"
is_listening_passive = False

async def broadcast(msg):
    for ws in connected_clients.copy():
        try: await ws.send_json(msg)
        except: connected_clients.discard(ws)

def stop_tts():
    jeevan_tts.stop()
    subprocess.run(["pkill", "-f", "aplay.*22050"], capture_output=True)

def on_wake_detected(ww_name, score):
    global is_listening_passive
    is_listening_passive = False
    wake_word.stop()
    asyncio.run_coroutine_threadsafe(broadcast({"type": "wake", "text": "Hey Jeevan detected!"}), loop)

loop = None

@app.on_event("startup")
async def startup():
    global loop
    loop = asyncio.get_event_loop()
    if HAS_WAKE:
        wake_word.on_wake_word(on_wake_detected)

@app.get("/")
async def root():
    html = open(os.path.join(static_dir, "index.html")).read()
    return HTMLResponse(html)

@app.get("/api/wake/start")
async def wake_start():
    global is_listening_passive
    is_listening_passive = True
    wake_word.start()
    return {"status": "started"}

@app.get("/api/wake/stop")
async def wake_stop():
    global is_listening_passive
    is_listening_passive = False
    wake_word.stop()
    return {"status": "stopped"}

@app.get("/api/models")
async def get_models():
    return {"groq": "Groq (Llama 3.1 8B)", "ollama": "Ollama (Qwen 2.5 1.5B)"}

@app.get("/api/memory")
async def get_memory():
    from memory import get_all_facts, get_all_preferences, get_recent_conversations
    return {
        "facts": get_all_facts(),
        "preferences": get_all_preferences(),
        "recent": get_recent_conversations(5)
    }

@app.websocket("/ws")
async def websocket_endpoint(websocket: WebSocket):
    global stop_requested, current_model
    await websocket.accept()
    connected_clients.add(websocket)
    history = []
    try:
        while True:
            data = await websocket.receive_json()
            msg_type = data.get("type", "")
            if msg_type == "model":
                current_model = data.get("model", "groq")
                await broadcast({"type": "model", "model": current_model})
                continue
            if msg_type == "stop":
                stop_requested = True
                stop_tts()
                await broadcast({"type": "done"})
                continue
            if processing_lock.locked():
                await broadcast({"type": "error", "text": "Busy"})
                continue
            async with processing_lock:
                stop_requested = False
                if msg_type == "text":
                    text = data.get("text", "").strip().lower()
                    if not text: continue
                    await broadcast({"type": "user", "text": text})
                    # Try direct action execution first (catches commands before AI)
                    direct_result = actions.exec_action(text)
                    if direct_result:
                        reply = direct_result
                    else:
                        reply = agents.process(text, history, current_model)
                    if stop_requested: await broadcast({"type": "done"}); continue
                    m = re.search(r"ACTION:\s*(.+)", reply)
                    if m:
                        result = actions.exec_action(m.group(1))
                        reply = re.sub(r"(?i)ACTION:\s*.+", "", reply).strip()
                        if result: reply = f"{reply} {result}" if reply else result
                    m = re.search(r"SEARCH:\s*(.+)", reply)
                    if m:
                        if stop_requested: continue
                        sr = actions.search_web(m.group(1).strip())
                        reply = agents.process(f"Web results: {sr}\nAnswer the user.", history, current_model)
                    if reply:
                        await broadcast({"type": "assistant", "text": reply})
                        if not stop_requested and current_model == "groq":
                            jeevan_tts.speak(reply)
                    await broadcast({"type": "done"})

                elif msg_type == "audio":
                    audio_data = base64.b64decode(data.get("audio", ""))
                    path = "/tmp/jeevan_query.webm"
                    with open(path, "wb") as f: f.write(audio_data)
                    if stop_requested: await broadcast({"type": "done"}); continue
                    whisper = WhisperModel("tiny", device="cpu", compute_type="int8")
                    segments, _ = whisper.transcribe(path, language="en", beam_size=1, vad_filter=True)
                    text = " ".join(seg.text.strip().lower() for seg in segments)
                    if text:
                        await broadcast({"type": "user", "text": text})
                        direct_result = actions.exec_action(text)
                        if direct_result:
                            reply = direct_result
                        else:
                            reply = agents.process(text, history, current_model)
                        if stop_requested: await broadcast({"type": "done"}); continue
                        m = re.search(r"ACTION:\s*(.+)", reply)
                        if m:
                            result = actions.exec_action(m.group(1))
                            reply = re.sub(r"(?i)ACTION:\s*.+", "", reply).strip()
                            if result: reply = f"{reply} {result}" if reply else result
                        m = re.search(r"SEARCH:\s*(.+)", reply)
                        if m:
                            if stop_requested: continue
                            sr = actions.search_web(m.group(1).strip())
                            reply = agents.process(f"Web results: {sr}\nAnswer the user.", history, current_model)
                        if reply:
                            await broadcast({"type": "assistant", "text": reply})
                            if not stop_requested and current_model == "groq":
                                jeevan_tts.speak(reply)
                    await broadcast({"type": "done"})
    except WebSocketDisconnect:
        connected_clients.discard(websocket)

if __name__ == "__main__":
    import uvicorn
    print("Jeevan AI — http://localhost:8765")
    uvicorn.run(app, host="0.0.0.0", port=8765)
