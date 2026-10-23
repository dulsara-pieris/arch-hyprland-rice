#!/usr/bin/env bash
# Animates the #custom-image widget in waybar by cycling CSS classes.
#
# Waybar runs this script as a "continuous worker" for custom/image because
# that module defines neither interval nor signal. Each printed JSON line is
# applied immediately; "class" becomes a CSS class on the widget, and
# style.css maps frame-0..frame-5 to the extracted GIF frames.
#
# Cleanup: waybar puts this script in its own process group and kills the
# whole group (SIGTERM) when the module or waybar stops, plus a parent-death
# signal covers crashes - so restarting waybar never leaves duplicate loops.
set -u

dir="${XDG_CONFIG_HOME:-$HOME/.config}/waybar/kurukuru-frames"
delay=0.12

trap 'exit 0' TERM INT

shopt -s nullglob
frames=("$dir"/frame-*.png)

if ((${#frames[@]} == 0)); then
    # No frames: keep the widget on the static GIF fallback in style.css.
    printf '{"text":" ","class":"no-frames"}\n'
    exit 0
fi

i=0
while :; do
    printf '{"text":" ","class":"frame-%d"}\n' "$((i % ${#frames[@]}))"
    sleep "$delay"
    i=$((i + 1))
done
