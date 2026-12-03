hl.bind("SUPER + W", hl.dsp.exec_cmd("ghostty"))
hl.bind("SUPER + Q", hl.dsp.window.close())
hl.bind("SUPER + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind("SUPER + SHIFT + F", hl.dsp.window.fullscreen())
hl.bind("SUPER + F", hl.dsp.exec_cmd("zen-browser"))

hl.bind("SUPER + left", hl.dsp.focus({ direction = "left" }))
hl.bind("SUPER + right", hl.dsp.focus({ direction = "right" }))
hl.bind("SUPER + up", hl.dsp.focus({ direction = "up" }))
hl.bind("SUPER + down", hl.dsp.focus({ direction = "down" }))


for i = 1, 5 do
    local key = tostring(i)
    hl.bind("SUPER + " .. key, hl.dsp.focus({ workspace = i }))
    hl.bind("SUPER + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })
hl.bind("SUPER + code:38", hl.dsp.exec_cmd("pkill -x fuzzel || fuzzel"))
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd("grim -g \"$(slurp -b ffffff24 -c ffffffcc -w 1)\" - | tee ~/Pictures/Screenshots/$(date +%Y-%m-%d_%H-%M-%S).png | wl-copy"))
hl.bind("ALT + SHIFT + S", hl.dsp.exec_cmd("grim - | tee ~/Pictures/Screenshots/$(date +%Y-%m-%d_%H-%M-%S).png | wl-copy"))
hl.bind("SUPER + N", hl.dsp.exec_cmd("/home/archkashak/.local/bin/wifi-menu"))
hl.bind("SUPER + C", hl.dsp.exec_cmd("/home/archkashak/.local/bin/clip-menu"))
hl.bind("SUPER + B", hl.dsp.exec_cmd("ghostty -e bluetui"))
hl.bind("SUPER + E", hl.dsp.exec_cmd("nemo"))



hl.bind("SUPER + X", hl.dsp.exec_cmd("/home/archkashak/.local/bin/power-menu"))

hl.bind("SUPER + code:52", hl.dsp.exec_cmd("ghostty -e btop"))
local vol_step = 1
hl.bind("SUPER + minus", hl.dsp.exec_cmd("/home/archkashak/.local/bin/vol-hold start down " .. vol_step))
hl.bind("SUPER + minus", hl.dsp.exec_cmd("/home/archkashak/.local/bin/vol-hold stop down"), { release = true })
hl.bind("SUPER + equal", hl.dsp.exec_cmd("/home/archkashak/.local/bin/vol-hold start up " .. vol_step))
hl.bind("SUPER + equal", hl.dsp.exec_cmd("/home/archkashak/.local/bin/vol-hold stop up"), { release = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("/home/archkashak/.local/bin/vol-hold start down " .. vol_step))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("/home/archkashak/.local/bin/vol-hold stop down"), { release = true })
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("/home/archkashak/.local/bin/vol-hold start up " .. vol_step))
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("/home/archkashak/.local/bin/vol-hold stop up"), { release = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"))
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"))
