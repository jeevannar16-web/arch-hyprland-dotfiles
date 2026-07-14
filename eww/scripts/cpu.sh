#!/bin/bash
top -bn1 | awk '/Cpu\(s\)/ {gsub(/,/, "", $2); printf "%.0f", 100 - $8}'
