local function has_nvidia()
  local f = io.open("/proc/driver/nvidia/version", "r")
  if f then
    f:close()
    return true
  end

  local p = io.popen("lspci -nn 2>/dev/null | grep -E 'VGA|3D|Display' | grep -qi 'nvidia' && echo yes")
  if p then
    local out = p:read("*a") or ""
    p:close()
    if out:match("yes") then
      return true
    end
  end

  return false
end

hl.env("ELECTRON_OZONE_PLATFORM_HINT", "wayland")
hl.env("XCURSOR_THEME", "Bibata-Modern-Classic")
hl.env("HYPRCURSOR_THEME", "Bibata-Modern-Classic")
hl.env("XCURSOR_SIZE", "16")
hl.env("HYPRCURSOR_SIZE", "16")

hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("GTK_THEME", "Adwaita:dark")

if has_nvidia() then
  hl.env("LIBVA_DRIVER_NAME", "nvidia")
  hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
else
  hl.env("LIBVA_DRIVER_NAME", "iHD")
end
