#!/bin/bash

# This line ensures that any global settings or variables are available if needed.
source "$CONFIG_DIR/colors.sh"

sketchybar --add item vpn right \
           --set vpn update_freq=10 \
                     script="$PLUGIN_DIR/vpn.sh" \
                     click_script="open -a 'ProtonVPN'" \
                     icon.padding_left=10 \
                     icon.font.size=15.0 \
                     label.drawing=on \
                     label.padding_left=10 \
                     background.padding_right=5 \
