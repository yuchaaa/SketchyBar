#!/bin/bash

# --- ICONS ---
ICON_PLAY=" " # Icon to show when music is PAUSED
ICON_PAUSE=" " # Icon to show when music is PLAYING
ICON_NOMEDIA="󰝛 " # Icon to show when music is PLAYING

# --- SCRIPT LOGIC ---
MEDIA_JSON=$(media-control get -h)

# Case 1: Music app is not running or no media has been played
if [ -z "$MEDIA_JSON" ]; then
  sketchybar --set $NAME icon="$ICON_PLAY" \
                         label="Player Not Open" \
                         drawing=on
  exit 0
fi

# Extract information using jq
BUNDLE_ID=$(echo "$MEDIA_JSON" | jq -r '.bundleIdentifier')
PLAYBACK_RATE=$(echo "$MEDIA_JSON" | jq -r '.playbackRate')
TITLE=$(echo "$MEDIA_JSON" | jq -r '.title')
ARTIST=$(echo "$MEDIA_JSON" | jq -r '.artist')

# Case 2: A non-music app is the last media source
if [ "$BUNDLE_ID" != "com.apple.Music" ]; then
  sketchybar --set $NAME drawing=on \
						 icon="$ICON_NOMEDIA" \
						 label="None Detected - Open Apple Music"
  exit 0
fi

# Case 3: Apple Music is the source
if [ "$PLAYBACK_RATE" -gt 0 ]; then
  # It's playing -> show the PAUSE icon
  sketchybar --set $NAME icon="$ICON_PLAY" \
                         label="$TITLE - $ARTIST" \
                         drawing=on
else
  # It's paused -> show the PLAY icon
  sketchybar --set $NAME icon="$ICON_PAUSE" \
                         label="$TITLE - $ARTIST" \
                         drawing=on
fi