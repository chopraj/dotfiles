#!/bin/sh

if [ "$SENDER" = "front_app_switched" ]; then
  APP_NAME="$INFO"
else
  APP_NAME="$(osascript -e 'tell application "System Events" to get name of first application process whose frontmost is true')"
fi

sketchybar --set "$NAME" label="$APP_NAME"
