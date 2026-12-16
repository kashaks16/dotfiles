# dotfiles

Minimal Arch Linux setup (~1.2 GB idle RAM) built around Hyprland (modular Lua), Waybar, Ghostty, Fuzzel, Yazi, Zsh, and btop.

## Stack

- **WM / Lock:** Hyprland (modular Lua config), Hyprlock
- **Bar / Launcher:** Waybar, Fuzzel, Mako
- **Terminal / Shell:** Ghostty, Zsh, Starship, Yazi, Lazygit, btop
- **GPU:** Auto-detects NVIDIA (`nvidia`, `LIBVA_DRIVER_NAME=nvidia`) and Intel (`mesa`, `vulkan-intel`, `intel-media-driver`, `LIBVA_DRIVER_NAME=iHD`)

## Installation

On a fresh Arch Linux installation:

    sudo pacman -S --needed git
    git clone https://github.com/kashaks16/dotfiles.git ~/dotfiles
    ~/dotfiles/install.sh

The script installs official and AUR packages (bootstraps `yay-bin` if missing), backs up conflicting files, and symlinks everything into `$HOME` via GNU Stow.

## Shortcuts

`Super` is the Windows / Command key on your keyboard.

| Keys | What it does |
| --- | --- |
| `Super + W` | Open terminal |
| `Super + F` | Open browser |
| `Super + E` | Open files |
| `Super + A` | Open app menu |
| `Super + Z` | Open system monitor (CPU, RAM, processes) |
| `Super + N` | Connect to Wi-Fi |
| `Super + B` | Connect Bluetooth devices |
| `Super + C` | Open copied text history |
| `Super + X` | Power menu (shut down, reboot, sleep) |
| `Super + Q` | Close active window |
| `Super + V` | Make window float over others / put back |
| `Super + Shift + F` | Fullscreen window |
| `Super + Arrow keys` | Switch focus between windows |
| `Super + 1–5` | Switch virtual desktop (1 to 5) |
| `Super + Shift + 1–5` | Move window to virtual desktop (1 to 5) |
| `Super + Left / Right click` | Move or resize window with mouse |
| `Super + Shift + S` | Screenshot selected area (saves file and copies image) |
| `Alt + Shift + S` | Fullscreen screenshot (saves file and copies image) |
| `Super + - / =` or media keys | Volume down / up / mute |

## Screenshots

![Desktop](assets/screenshot-github.png)
![Launcher](assets/screenshot-fuzzel-github.png)
![Music Player](assets/screenshot-tauon-github.png)
