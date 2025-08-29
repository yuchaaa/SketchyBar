#!/bin/bash

# Trigger the brew_udpate event when brew update or upgrade is run from cmdline
# e.g. via function in .zshrc

brew=(
	icon=
	label=
	# label.font="OperatorMono Nerd Font:Bold Italic:14.0"
	icon.color="$BLUE"
	label.color="$BLUE"
	icon.padding.right=10
	icon.padding.left=10
	padding_right=5
	padding_left=5
	background.color="$TRANSPARENT"
  	background.border_color="$TRANSPARENT"
	script="$PLUGIN_DIR/brew.sh"
)

sketchybar --add event brew_update \
	--add item brew right \
	--set brew "${brew[@]}" \
	--subscribe brew brew_update
