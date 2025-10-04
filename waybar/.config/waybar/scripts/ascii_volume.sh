#!/bin/bash

vol=$(pactl get-sink-volume @DEFAULT_SINK@ | grep -oP '\d+%' | head -1 | tr -d '%')
mute=$(pactl get-sink-mute @DEFAULT_SINK@ | grep -q yes && echo " [M]" || echo "")

max=10
filled=$((vol * max / 100))
empty=$((max - filled))

bar=$(printf '█%.0s' $(seq 1 $filled))
bar+=$(printf '░%.0s' $(seq 1 $empty))

echo "VOL [$bar] $vol%$mute"
