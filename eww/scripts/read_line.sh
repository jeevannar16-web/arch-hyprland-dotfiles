#!/bin/bash
val=$(sed -n "${2}p" "$1" 2>/dev/null || echo 0)
echo "${val:-0}"
