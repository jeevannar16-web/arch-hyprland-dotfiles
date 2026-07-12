#!/bin/bash
DIR="$HOME/.config/jarvis"
MODEL="${2:-qwen2.5-coder:1.5b}"
FOLDER="${1:-$PWD}"
exec kitty -e "$DIR/code-assist.py" "$FOLDER" "$MODEL"
