#!/bin/bash

calendar=(
  icon=cal
  icon.font="$FONT:Bold:14.0"
  icon.padding_left=10
  icon.padding_right=40
  label.width=45
  label.align=right
  label.padding_right=0
  padding_left=0
  update_freq=30
  script="$PLUGIN_DIR/calendar.sh"
  #click_script="$PLUGIN_DIR/calendar_click.sh"
  background.color="$TRANSPARENT"
  background.border_color="$TRANSPARENT"
)

sketchybar --add item calendar right \
  --set calendar "${calendar[@]}" \
  --subscribe calendar system_woke
