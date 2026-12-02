#!/bin/bash

# Startup and --update run this without the event's variable, so ask AeroSpace.
FOCUSED_WORKSPACE="${FOCUSED_WORKSPACE:-$(aerospace list-workspaces --focused 2>/dev/null)}"

# The background is always drawn so every item keeps the same height;
# only its color marks the focused workspace.
if [ "$1" = "$FOCUSED_WORKSPACE" ]; then
    sketchybar --set "$NAME" background.color=0x44ffffff
else
    sketchybar --set "$NAME" background.color=0x00ffffff
fi
