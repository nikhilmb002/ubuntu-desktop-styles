#!/bin/sh
sleep "${1:-0}"
D="$HOME/.config/space-glass"
pkill -f 'conky.*space-glass'
conky -c "$D/left.conf" &
conky -c "$D/right.conf" &
wait
