#!/bin/bash
if command -v nvidia-smi &>/dev/null; then
  gpu=$(nvidia-smi --query-gpu=utilization.gpu --format=csv,noheader,nounits 2>/dev/null | head -1)
  echo "${gpu:-0}"
elif command -v intel_gpu_top &>/dev/null; then
  intel_gpu_top -J 2>/dev/null | python3 -c "import sys,json; d=json.load(sys.stdin); print(int(d.get('engines',{}).get('Render/3D',{}).get('busy',0)))" 2>/dev/null || echo "0"
else
  echo "0"
fi
