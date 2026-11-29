HISTFILE=~/.zsh_history
HISTSIZE=20000
SAVEHIST=20000
setopt SHARE_HISTORY HIST_IGNORE_DUPS HIST_IGNORE_ALL_DUPS HIST_IGNORE_SPACE AUTO_CD

autoload -Uz compinit
compinit -d ~/.cache/zcompdump
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey "^[[A" up-line-or-beginning-search
bindkey "^[[B" down-line-or-beginning-search
bindkey "^[[1;5C" forward-word
bindkey "^[[1;5D" backward-word

# Графітова тема для fzf + прев'ю файлів через bat
export FZF_DEFAULT_OPTS="--height=40% --layout=reverse --border=rounded --color=bg+:#27272a,bg:#18181b,spinner:#a1a1aa,hl:#f4f4f5,fg:#d4d4d8,header:#71717a,info:#a1a1aa,pointer:#f4f4f5,marker:#f4f4f5,fg+:#ffffff,prompt:#a1a1aa,hl+:#ffffff"
export FZF_CTRL_T_OPTS="--preview 'bat -n --color=always --line-range :100 {} 2>/dev/null || eza --tree --level=2 --icons {}'"

# Кольорові man-сторінки через bat
export MANPAGER="sh -c 'col -bx | bat -l man -p'"

# Аліаси та суфікси
alias ls='eza --icons --group-directories-first'
alias ll='eza -lah --icons --group-directories-first --git'
alias lt='eza --tree --level=2 --icons --group-directories-first'
alias cat='bat --paging=never'
alias grep='grep --color=auto'
alias ..='cd ..'
alias ...='cd ../..'
alias lg='lazygit'
alias pacclean='sudo pacman -Rns $(pacman -Qdtq)'

alias -s {lua,toml,json,jsonc,conf,md,txt,sh,py,c,cpp,asm}=micro

function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	yazi "$@" --cwd-file="$tmp"
	if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
		builtin cd -- "$cwd"
	fi
	rm -f -- "$tmp"
}

source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#71717a'

source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
ZSH_HIGHLIGHT_STYLES[command]='fg=#f4f4f5,bold'
ZSH_HIGHLIGHT_STYLES[alias]='fg=#f4f4f5,bold'
ZSH_HIGHLIGHT_STYLES[builtin]='fg=#e4e4e7,bold'
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#ef4444,bold'
ZSH_HIGHLIGHT_STYLES[path]='fg=#d4d4d8,underline'
ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#a1a1aa'
ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#a1a1aa'

eval "$(fzf --zsh)"
eval "$(zoxide init zsh)"
eval "$(starship init zsh)"

# Швидкі комбінації для yazi (Alt+y) та lazygit (Alt+g)
function _yazi_widget() {
	BUFFER="y"
	zle accept-line
}
zle -N _yazi_widget
bindkey '^[y' _yazi_widget

function _lazygit_widget() {
	BUFFER="lg"
	zle accept-line
}
zle -N _lazygit_widget
bindkey '^[g' _lazygit_widget

# Fastfetch on interactive shell start
if [[ -o interactive ]] && command -v fastfetch >/dev/null 2>&1; then
  fastfetch
fi

if [[ -o interactive ]] && command -v fastfetch >/dev/null 2>&1; then
  fastfetch
fi

if [[ -o interactive ]] && command -v fastfetch >/dev/null 2>&1; then
  fastfetch
fi
