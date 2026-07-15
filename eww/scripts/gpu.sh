#!/bin/bash
GPU=0
if command -v nvidia-smi &>/dev/null; then
  GPU=$(nvidia-smi --query-gpu=utilization.gpu --format=csv,noheader,nounits 2>/dev/null | head -1)
fi
echo "${GPU:-0}"
