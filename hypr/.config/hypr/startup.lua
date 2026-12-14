hl.exec_cmd('pgrep -x swaybg >/dev/null || swaybg -i "' .. os.getenv("HOME") .. '/Videos/pywallpaper.jpg" -m fill &')
hl.exec_cmd('pgrep -x waybar >/dev/null || waybar &')
