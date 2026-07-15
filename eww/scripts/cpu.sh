#!/bin/bash
top -bn1 | awk '/Cpu\(s\)|%Cpu/ {gsub(/,/, "", $8); printf "%.0f", 100 - $8; exit}'
