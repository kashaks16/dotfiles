#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# 1. Офіційні пакети + stow
if [[ -f "$DOTFILES_DIR/pkglist-official.txt" ]]; then
  sudo pacman -Syu --needed - < "$DOTFILES_DIR/pkglist-official.txt"
fi

# 2. AUR-пакети через yay (якщо стоїть)
if [[ -f "$DOTFILES_DIR/pkglist-aur.txt" ]] && command -v yay >/dev/null 2>&1; then
  yay -S --needed - < "$DOTFILES_DIR/pkglist-aur.txt"
fi

# 3. Бекап існуючих конфігів, щоб stow не матюкався на конфлікти
cd "$DOTFILES_DIR"
for pkg in */; do
  pkg="${pkg%/}"
  [[ "$pkg" == ".git" ]] && continue
  while IFS= read -r -d '' file; do
    rel="${file#"$pkg/"}"
    target="$HOME/$rel"
    if [[ -e "$target" && ! -L "$target" ]]; then
      mkdir -p "$(dirname "$target")"
      mv "$target" "${target}.bak.$(date +%s)"
    fi
  done < <(find "$pkg" -type f -print0)
done

# 4. Розкладка сімлінків у $HOME через stow
for pkg in */; do
  pkg="${pkg%/}"
  [[ "$pkg" == ".git" ]] && continue
  stow -v -R -t "$HOME" "$pkg"
done

echo "Готово. Перезалогінься або перезапусти сесію."
