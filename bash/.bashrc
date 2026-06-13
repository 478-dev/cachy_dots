export EDITOR=nvim
export VISUAL=nvim
export PAGER=less
export LESS="-R --use-color -Dd+r$Du+b"
export PATH="$HOME/.local/bin:$PATH"
export CARAPACE_BRIDGES='zsh,fish,bash,inshellisense'

alias ls='lsd --group-dirs first'
alias ll='lsd -lah --group-dirs first'
alias la='lsd -A --group-dirs first'
alias lt='lsd --tree --depth 2'
alias cat='bat --style=plain --paging=never'
alias grep='grep --color=auto'
alias dux='dua interactive'
alias df='duf'
alias top='btop'
alias fm='yazi'
alias mc='mc -x'
alias fetch='fastfetch'
alias ff='fastfetch'
alias cava='cava -p "$HOME/.config/cava/config"'

[[ -r /usr/share/bash-completion/bash_completion ]] && source /usr/share/bash-completion/bash_completion

if command -v fzf >/dev/null 2>&1; then
    source /usr/share/fzf/key-bindings.bash 2>/dev/null || true
    source /usr/share/fzf/completion.bash 2>/dev/null || true
fi

if command -v carapace >/dev/null 2>&1; then
    source <(carapace _carapace bash)
fi

eval "$(zoxide init bash --cmd cd)"

if command -v starship >/dev/null 2>&1; then
    eval "$(starship init bash)"
fi
