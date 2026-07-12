#!/bin/bash
DIR="$HOME/.config/jarvis"
MODEL="${1:-qwen2.5-coder:1.5b}"
exec kitty -e "$DIR/ollama-chat.py" "$MODEL"
