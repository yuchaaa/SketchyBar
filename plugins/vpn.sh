#!/bin/bash

# Source your color variables so we can use them below
source "$CONFIG_DIR/colors.sh" 

# --- Settings ---
CONNECTED_ICON="􀎡"
DISCONNECTED_ICON="􀎥"
COLOR_CONNECTED="$GREEN"
COLOR_DISCONNECTED="$ORANGE"

# --- Logic ---
VPN_COUNT=$(ifconfig | grep -c "utun")

# Check if the utun count is greater than your system's base count of 12
if [ "$VPN_COUNT" -gt 12 ]; then
  # VPN is ON
  sketchybar --set "$NAME" icon="$CONNECTED_ICON" \
                           icon.color="$COLOR_CONNECTED" \
                           #label="VPN ON" \
                           #label.color="$COLOR_CONNECTED"
else
  # VPN is OFF
  sketchybar --set "$NAME" icon="$DISCONNECTED_ICON" \
                           icon.color="$COLOR_DISCONNECTED" \
                           #label="VPN OFF" \
                           #label.color="$COLOR_DISCONNECTED"
fi