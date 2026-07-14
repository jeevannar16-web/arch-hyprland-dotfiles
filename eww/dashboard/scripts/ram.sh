#!/bin/bash
ram=$(free -m | awk '/Mem:/ {printf "%d", $3/$2 * 100}')
echo "${ram:-0}"
