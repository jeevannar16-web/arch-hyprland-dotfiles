#!/bin/bash
BUCKET=$1
total=$(free | awk '/Mem:/ {print $2}')
used=$(free | awk '/Mem:/ {print $3}')
bucket_size=$((total / 5))
bucket_min=$(( (BUCKET - 1) * bucket_size ))
bucket_max=$(( BUCKET * bucket_size ))

if [ "$used" -ge "$bucket_max" ]; then
  echo 100
elif [ "$used" -le "$bucket_min" ]; then
  echo 0
else
  fill=$(( (used - bucket_min) * 100 / bucket_size ))
  echo "$fill"
fi
