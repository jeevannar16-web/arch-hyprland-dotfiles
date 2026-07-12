#!/bin/bash
if eww active-windows 2>/dev/null | grep -q "sysmon"; then
  eww close sysmon
else
  eww daemon 2>/dev/null
  eww open sysmon
fi
