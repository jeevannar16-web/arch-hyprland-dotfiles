#!/bin/bash
df / | awk 'NR==2 {gsub(/%/, ""); print $5}'
