# 🤖 AI Stack — Agents, Editors & Assistants

> Every AI tool on this system in one tree. Short descriptions only.

```
┌────────────────────────────────────────────────────────────────────┐
│                      🧠 AI ON THIS SYSTEM                          │
│                                                                    │
│  ├── 🎤 Jarvis (Voice AI Assistant)                                │
│  │   ├── 📡 Groq API (Whisper → Llama 3.1 8B)                     │
│  │   │   └── 💬 AI one-shot  [Super+J] — record, transcribe, act  │
│  │   ├── 🧠 Ollama (local LLM)                                    │
│  │   │   └── 💬 ollama-chat  [Super+K] — private AI chat           │
│  │   ├── 🤖 Code Assistant (local LLM)                             │
│  │   │   └── 💻 code-assist [Super+Shift+K] — code help w/ picker  │
│  │   └── 🎯 Regex mode    [Super+H] — 100+ offline commands        │
│  │                                                                    │
│  ├── 🏠 Trae IDE (Free AI Editor, 1.1GB)                          │
│  │   ├── 🚀 trae  → ~/.local/opt/trae/bin/trae                    │
│  │   └── 📝 AI autocomplete, chat, agent mode built-in             │
│  │                                                                    │
│  ├── 💻 opencode (Terminal AI Assistant)                           │
│  │   ├── 📂 ~/.config/opencode/ — config + skills                  │
│  │   └── 🔗 opencode.ai — answers system questions in terminal     │
│  │                                                                    │
│  └── 🗒️ Obsidian (Notes, ~200MB)                                  │
│      ├── 🚀 obsidian → ~/.local/opt/Obsidian/obsidian              │
│      └── 📝 Markdown notes + local AI plugins (optional)           │
│                                                                    │
└────────────────────────────────────────────────────────────────────┘
```

## 🎤 Jarvis — Voice AI Assistant

| Mode | Keybind | What it does |
|------|---------|--------------|
| Voice command | `Super+H` | Record → match regex → execute system action (offline) |
| AI one-shot | `Super+J` | Record → Groq Whisper → Groq Llama 3.1 8B → notify-send |
| Test mode | `Super+Shift+H` | Record → show VAD/transcription data |
| Ollama chat | `Super+K` | Launch ollama terminal chat (qwen2.5-coder:1.5b) |
| Code assist | `Super+Shift+K` | Pick folder → ollama answers code questions |

**Location:** `~/.config/jarvis/` — all scripts, models, env
**Env:** `~/.config/jarvis/env` (gitignored) — Groq, Gemini, OpenRouter keys
**Venv:** `~/.local/share/jarvis-env/`
**Models:** `~/.config/jarvis/models/` — Whisper tiny (~75MB)

## 🏠 Trae IDE — Free Unlimited AI Editor

| Path | Size |
|------|------|
| `~/.local/opt/trae/` | 1.1 GB |
| `~/.local/bin/trae` | Symlink → launcher |
| `~/.local/share/applications/trae.desktop` | Desktop entry |

**Launch:** `trae` or app menu
**Flag:** `--password-store="basic"` (fixes keyring error on Wayland)

## 💻 opencode — Terminal AI Assistant

**Config:** `~/.config/opencode/`
**Launch:** `opencode "ask something"`
**Role:** Answers system/ config questions — you're talking to it now.

## 🗒️ Obsidian — Notes App

**Path:** `~/.local/opt/Obsidian/` (~200MB)
**Launch:** `obsidian` or app menu
**Format:** Plain `.md` files — no lock-in

---

### ⚡ API Keys Used

```
Groq (primary)     → Whisper + Llama 3.1 8B  — fastest
Gemini (fallback)  → transcription + chat     — free tier
OpenRouter          → alternative LLM routing  — backup
```

### 📦 Models (Local)

```
qwen2.5-coder:1.5b   — 1.1 GB  — default for code & chat
qwen2.5-coder:0.5b   — 397 MB  — lightweight fallback
whisper-tiny         — ~75 MB  — offline transcription (legacy)
```
