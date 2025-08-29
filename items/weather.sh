#!/bin/bash

sketchybar --add alias "iStat Menus Menubar,com.bjango.istatmenus.weather" left \
  --rename "iStat Menus Menubar,com.bjango.istatmenus.weather" weather_alias \
  --set weather_alias icon.drawing=off \
  label.drawing=off \
  background.padding_right=0 \
  background.padding_left=0 \
  width = 15 \
  padding_right=10 \
  padding_left=10 \
  alias.color="$WHITE" \
  update_freq=10

# sketchybar --add bracket stats temp_alias network_alias ram_alias \
#   --set stats "${stats_bracket[@]}"