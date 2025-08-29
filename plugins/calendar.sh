#!/bin/bash

# Get the current hour in 24-hour format
HOUR=$(date '+%H')

# Determine if it's 午前 (AM) or 午後 (PM)
if [ "$HOUR" -lt 12 ]; then
  MERIDIEM="午前"
else
  MERIDIEM="午後"
fi

# Set the icon with the new date format and the label with the time
sketchybar --set "$NAME" \
           icon="􀉉 $(date '+%Y年%-m月%d日(%a)')" \
           label="$MERIDIEM $(date '+%I:%M')"