#!/bin/bash
disk=$(df -h / | awk 'NR==2 {gsub(/%/,""); print $5}')
echo "${disk:-0}"
