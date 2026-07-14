#!/bin/bash
PREV_TOTAL=0
PREV_IDLE=0
cpuFile="/tmp/.eww_cpu"

if [[ -f "${cpuFile}" ]]; then
  read PREV_TOTAL PREV_IDLE < "${cpuFile}"
fi

CPU=($(cat /proc/stat | grep '^cpu '))
unset "CPU[0]"
IDLE=${CPU[4]}
TOTAL=0
for VALUE in "${CPU[@]:0:4}"; do
  TOTAL=$((TOTAL + VALUE))
done

if [[ "${PREV_TOTAL}" != "" && "${PREV_IDLE}" != "" ]] && (( PREV_TOTAL > 0 )); then
  DIFF_IDLE=$((IDLE - PREV_IDLE))
  DIFF_TOTAL=$((TOTAL - PREV_TOTAL))
  DIFF_USAGE=$(( (1000 * (DIFF_TOTAL - DIFF_IDLE) / DIFF_TOTAL + 5) / 10 ))
  echo "${DIFF_USAGE}"
else
  echo "0"
fi
echo "${TOTAL} ${IDLE}" > "${cpuFile}"
