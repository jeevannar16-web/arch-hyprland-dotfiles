#!/bin/bash
if eww active-windows 2>/dev/null | grep -q "bar"; then
  eww close bar
else
  eww daemon 2>/dev/null
  eww open bar
fi
