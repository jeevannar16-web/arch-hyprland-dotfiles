#!/bin/bash
if command -v nvidia-smi &>/dev/null; then
  nvidia-smi --query-gpu=utilization.gpu --format=csv,noheader,nounits | head -1
else
  echo 0
fi
