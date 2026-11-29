hl.exec_cmd("pgrep -x waybar >/dev/null || waybar -c ~/.config/waybar/config.jsonc -s ~/.config/waybar/style.css")
hl.exec_cmd("pgrep -x awww-daemon >/dev/null || awww-daemon")
hl.exec_cmd("sleep 1 && awww img /home/archkashak/wallpapers/library/monochrome/mon-15.jpg --transition-type none")
