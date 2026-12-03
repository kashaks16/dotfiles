#!/usr/bin/env bash

SOCKET="/tmp/mpv-bg.sock"
RUNTIME_DIR="${XDG_RUNTIME_DIR:-/run/user/$(id -u)}"
SIG="${HYPRLAND_INSTANCE_SIGNATURE:-$(ls -1t "$RUNTIME_DIR/hypr/" 2>/dev/null | head -n1)}"
HYPR_SOCK="$RUNTIME_DIR/hypr/$SIG/.socket2.sock"

pause_wp() {
    echo '{ "command": ["set_property", "pause", true] }' | socat - "$SOCKET" >/dev/null 2>&1
}

play_wp() {
    echo '{ "command": ["set_property", "pause", false] }' | socat - "$SOCKET" >/dev/null 2>&1
}

socat -U - "UNIX-CONNECT:$HYPR_SOCK" | while read -r line; do
    case "$line" in
        "fullscreen>>1")
            pause_wp
            ;;
        "fullscreen>>0")
            play_wp
            ;;
        "workspace>>"*|"activewindow>>"*)
            IS_FS=$(hyprctl -i "$SIG" activeworkspace -j 2>/dev/null | grep -o '"hasfullscreen": true')
            if [ -n "$IS_FS" ]; then
                pause_wp
            else
                play_wp
            fi
            ;;
    esac
done
