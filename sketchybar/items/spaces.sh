#!/usr/bin/env sh

sketchybar --add event aerospace_workspace_change
RED=0xffed8796
# Keep in sync with aerospace/aerospace.toml
for sid in 1 2 3 4 5 6 7 8 9 A B C D E F; do
    sketchybar --add item "space.$sid" left \
        --subscribe "space.$sid" aerospace_workspace_change \
        --set "space.$sid" \
        icon="$sid"\
                              icon.padding_left=22                          \
                              icon.padding_right=22                         \
                              label.padding_right=33                        \
                              icon.highlight_color=$RED                     \
                              background.color=0x00ffffff \
                              background.corner_radius=5 \
                              background.height=30 \
                              background.drawing=on                          \
                              label.font="sketchybar-app-font:Regular:16.0" \
                              label.background.height=30                    \
                              label.background.drawing=on                   \
                              label.background.color=0xff494d64             \
                              label.background.corner_radius=9              \
                              label.drawing=off                             \
        click_script="aerospace workspace $sid" \
        script="$CONFIG_DIR/plugins/aerospacer.sh $sid"
done

sketchybar   --add item       separator left                          \
             --set separator  icon="↓"                               \
                              icon.font="$FONT:Semibold:14.0"        \
                              background.padding_left=15              \
                              background.padding_right=15             \
                              label.drawing=off                       \
                              associated_display=active               \
                              icon.color=$WHITE
