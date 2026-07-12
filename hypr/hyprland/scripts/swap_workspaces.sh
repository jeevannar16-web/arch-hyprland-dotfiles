#!/bin/bash
WS1=$1
WS2=$2
TEMP=999
hyprctl clients -j | jq -r ".[] | select(.workspace.id==$WS1) | .address" | while read addr; do
    hyprctl dispatch movetoworkspacesilent $TEMP,address:$addr
done
hyprctl clients -j | jq -r ".[] | select(.workspace.id==$WS2) | .address" | while read addr; do
    hyprctl dispatch movetoworkspacesilent $WS1,address:$addr
done
hyprctl clients -j | jq -r ".[] | select(.workspace.id==$TEMP) | .address" | while read addr; do
    hyprctl dispatch movetoworkspacesilent $WS2,address:$addr
done
