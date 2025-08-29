#!/bin/bash

source "$CONFIG_DIR/colors.sh"

COUNT="$(brew outdated | wc -l | tr -d ' ')"
sleep 5
COLOR=$RED

case "$COUNT" in
[3-5][0-9])
	COLOR=$ORANGE
	COUNT=
	;;
[1-2][0-9])
	COLOR=$YELLOW
	COUNT=
	;;
[1-9])
	COLOR=$BLUE
	COUNT=
	;;
0)
	COLOR=$GREEN
	COUNT=
	;;
esac

sketchybar --set "$NAME" label="$COUNT" icon.color="$COLOR" label.color="$COLOR"