#!/bin/bash

music=(
  # This script will now run every 5 seconds to get the media status
  update_freq=1
  script="$PLUGIN_DIR/music.sh"

  # --- STYLE AND LAYOUT ---
  icon=􀊄                 # Default icon (paused)
  icon.padding_left=15
  icon.padding_right=5
  label=""    # Default label
  label.max_chars=40      # Truncate and scroll if the label is longer than this
  label.padding_right=25
  scroll_texts=on         # Enable scrolling for long song titles
  label.scroll_duration=300 # <-- Corrected scroll speed (15 seconds)
  drawing=off             # Start with the item hidden
)

sketchybar --add item music right \
           --set music "${music[@]}"