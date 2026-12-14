#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OFFICIAL_LIST="$DOTFILES_DIR/pkglist-official.txt"
AUR_LIST="$DOTFILES_DIR/pkglist-aur.txt"

detect_gpu() {
  if command -v lspci >/dev/null 2>&1; then
    if lspci -nn | grep -E "VGA|3D|Display" | grep -qi "nvidia"; then
      echo "nvidia"
      return
    fi
    if lspci -nn | grep -E "VGA|3D|Display" | grep -qi "intel"; then
      echo "intel"
      return
    fi
    if lspci -nn | grep -E "VGA|3D|Display" | grep -qiE "amd|ati|radeon"; then
      echo "amd"
      return
    fi
  fi
  echo "generic"
}

GPU_VENDOR="$(detect_gpu)"
echo "Detected GPU: $GPU_VENDOR"

if [[ -f "$OFFICIAL_LIST" ]]; then
  mapfile -t pkgs < <(grep -vE '^\s*(#|$)' "$OFFICIAL_LIST")
  if [[ "$GPU_VENDOR" == "intel" ]]; then
    pkgs+=(mesa vulkan-intel intel-media-driver)
  elif [[ "$GPU_VENDOR" == "amd" ]]; then
    pkgs+=(mesa vulkan-radeon libva-mesa-driver)
  fi
  ((${#pkgs[@]} > 0)) && sudo pacman -Syu --needed --noconfirm "${pkgs[@]}"
fi

if ! command -v yay >/dev/null 2>&1; then
  echo "Installing yay-bin..."
  sudo pacman -S --needed --noconfirm git base-devel
  rm -rf /tmp/yay-bin
  git clone https://aur.archlinux.org/yay-bin.git /tmp/yay-bin
  (cd /tmp/yay-bin && makepkg -si --noconfirm)
  rm -rf /tmp/yay-bin
fi

if [[ -f "$AUR_LIST" ]] && command -v yay >/dev/null 2>&1; then
  mapfile -t aur_pkgs < <(grep -vE '^\s*(#|$)' "$AUR_LIST")
  ((${#aur_pkgs[@]} > 0)) && yay -S --needed --noconfirm "${aur_pkgs[@]}"
fi

for pkg_dir in "$DOTFILES_DIR"/*/; do
  pkg="$(basename "$pkg_dir")"
  [[ "$pkg" == ".git" || "$pkg" == "nemo" || "$pkg" == "assets" ]] && continue
  while IFS= read -r -d '' file; do
    rel="${file#"$pkg_dir"}"
    target="$HOME/$rel"
    if [[ -e "$target" && ! -L "$target" ]]; then
      mkdir -p "$(dirname "$target")"
      mv "$target" "${target}.bak.$(date +%s)"
    fi
  done < <(find "$pkg_dir" -type f -print0)
done

for pkg_dir in "$DOTFILES_DIR"/*/; do
  pkg="$(basename "$pkg_dir")"
  [[ "$pkg" == ".git" || "$pkg" == "nemo" || "$pkg" == "assets" ]] && continue
  stow -v -R -d "$DOTFILES_DIR" -t "$HOME" "$pkg"
done

if command -v gsettings >/dev/null 2>&1; then
  gsettings set org.gnome.desktop.interface cursor-theme "Bibata-Modern-Classic"
  gsettings set org.gnome.desktop.interface cursor-size 18
  gsettings set org.gnome.desktop.interface gtk-theme "adw-gtk3-dark" 2>/dev/null || true
  gsettings set org.gnome.desktop.interface icon-theme "Papirus-Dark" 2>/dev/null || true
  gsettings set org.gnome.desktop.interface icon-theme "Papirus-Dark" 2>/dev/null || true
  gsettings set org.gnome.desktop.interface color-scheme "prefer-dark"
fi

echo "Done. Relogin or restart session."
dconf load /org/nemo/ < "$HOME/dotfiles/nemo/nemo.dconf"
