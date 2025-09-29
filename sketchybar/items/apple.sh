#!/bin/bash

# Load global styles, colors and icons
source "$HOME/.config/colors.sh"
source "$HOME/.config/icons.sh"
source "$HOME/.config/sketchybar/globalstyles.sh"

POPUP_OFF='sketchybar --set logo popup.drawing=off'

logo=(
  "${menu_defaults[@]}"
  icon=󰣇
  icon.font="Hack Nerd Font:Regular:23.0"
  icon.color=$COLOR_WHITE
  label.drawing=off
  popup.align=left
  popup.y_offset=3
  icon.padding_left=5
  icon.padding_right=5
  popup.background.color=$COLOR_BLACK
  click_script="sketchybar --set logo popup.drawing=toggle"
  --subscribe logo mouse.exited
  mouse.exited.global
)

logo_about=(
  "${menu_item_defaults[@]}"
  icon=󰋃
  icon.font="Hack Nerd Font:Regular:16.0"
  label="About This Mac"
  label.color=$COLOR_WHITE
  click_script="open x-apple.systempreferences:com.apple.SystemProfiler.AboutExtension; $POPUP_OFF"
  "${separator[@]}"
)

logo_settings=(
  "${menu_item_defaults[@]}"
  icon=󰒓
  icon.font="Hack Nerd Font:Regular:16.0"
  label="System Settings"
  label.color=$COLOR_WHITE
  click_script="open -a 'System Settings'; $POPUP_OFF"
)

logo_appstore=(
  "${menu_item_defaults[@]}"
  icon=󰣇
  icon.font="Hack Nerd Font:Regular:16.0"
  label="App Store"
  label.color=$COLOR_WHITE
  click_script="open -a 'App Store'; $POPUP_OFF"
  "${separator[@]}"
)

logo_sleep=(
  "${menu_item_defaults[@]}"
  icon=󰤄
  icon.font="Hack Nerd Font:Regular:16.0"
  label="Sleep"
  label.color=$COLOR_WHITE
  click_script="pmset sleepnow; $POPUP_OFF"
)

logo_restart=(
  "${menu_item_defaults[@]}"
  icon=󰜉
  icon.font="Hack Nerd Font:Regular:16.0"
  label="Restart…"
  label.color=$COLOR_WHITE
  click_script="osascript -e 'tell app \"loginwindow\" to «event aevtrrst»'; $POPUP_OFF"
)

logo_shutdown=(
  "${menu_item_defaults[@]}"
  icon=󰐥
  icon.font="Hack Nerd Font:Regular:16.0"
  label="Shut Down…"
  label.color=$COLOR_WHITE
  click_script="osascript -e 'tell app \"loginwindow\" to «event aevtrsdn»'; $POPUP_OFF"
)

logo_lockscreen=(
  "${menu_item_defaults[@]}"
  icon=󰌾
  icon.font="Hack Nerd Font:Regular:16.0"
  label="Lock Screen    ⌃⌘Q"
  label.color=$COLOR_WHITE
  click_script="osascript -e 'tell application \"System Events\" to keystroke \"q\" using {command down,control down}'; $POPUP_OFF"
)

logo_logout=(
  "${menu_item_defaults[@]}"
  icon=󰍃
  icon.font="Hack Nerd Font:Regular:16.0"
  label="Log Out ${USER}… ⇧⌘Q"
  label.color=$COLOR_WHITE
  click_script="osascript -e 'tell app \"System Events\" to log out'; $POPUP_OFF"
  "${separator[@]}"
)

logo_refresh=(
  "${menu_item_defaults[@]}"
  icon=󰑐
  icon.font="Hack Nerd Font:Regular:16.0"
  label="Refresh Sketchybar"
  label.color=$COLOR_WHITE
  click_script="$POPUP_OFF; sketchybar --update"
)

logo_activity=(
  "${menu_item_defaults[@]}"
  icon=󰍹
  icon.font="Hack Nerd Font:Regular:16.0"
  label="Activity Monitor"
  label.color=$COLOR_WHITE
  click_script="open -a 'Activity Monitor'; $POPUP_OFF"
)

logo_force_quit=(
  "${menu_item_defaults[@]}"
  icon=󱆴
  icon.font="Hack Nerd Font:Regular:16.0"
  label="Force Quit…"
  label.color=$COLOR_WHITE
  click_script="osascript -e 'tell application \"System Events\" to key code 53 using {option down, command down}'; $POPUP_OFF"
)

sketchybar \
  --add item logo left \
  --set logo "${logo[@]}" \
  \
  --add item logo.about popup.logo \
  --set logo.about "${logo_about[@]}" \
  \
  --add item logo.settings popup.logo \
  --set logo.settings "${logo_settings[@]}" \
  \
  --add item logo.appstore popup.logo \
  --set logo.appstore "${logo_appstore[@]}" \
  \
  --add item logo.activity popup.logo \
  --set logo.activity "${logo_activity[@]}" \
  \
  --add item logo.force_quit popup.logo \
  --set logo.force_quit "${logo_force_quit[@]}" \
  \
  --add item logo.sleep popup.logo \
  --set logo.sleep "${logo_sleep[@]}" \
  \
  --add item logo.restart popup.logo \
  --set logo.restart "${logo_restart[@]}" \
  \
  --add item logo.shut_down popup.logo \
  --set logo.shut_down "${logo_shutdown[@]}" \
  \
  --add item logo.lock_screen popup.logo \
  --set logo.lock_screen "${logo_lockscreen[@]}" \
  \
  --add item logo.logout popup.logo \
  --set logo.logout "${logo_logout[@]}" \
  \
  --add item logo.refresh popup.logo \
  --set logo.refresh "${logo_refresh[@]}"
