#!/bin/bash
DIR="$HOME/.config/jarvis"
MODEL="${1:-qwen2.5-coder:0.5b}"

if ! curl -s http://localhost:11434/api/tags >/dev/null 2>&1; then
    notify-send "Ollama" "Server not running. Starting..."
    systemctl --user start ollama.service
    sleep 2
fi

TERM_CMD="kitty"

exec "$TERM_CMD" -e bash -c "
echo '=== Ollama Chat: $MODEL ==='
echo 'Type your message (Ctrl+D to exit)'
echo ''
while true; do
    echo -n '> '
    read -r input
    [ -z \"\$input\" ] && continue
    echo ''
    curl -s http://localhost:11434/api/generate -d '{\"model\":\"'"$MODEL"'\",\"prompt\":\"'"\$input"'\",\"stream\":false}' | python3 -c \"import sys,json; print(json.load(sys.stdin)['response'])\"
    echo ''
done
"
