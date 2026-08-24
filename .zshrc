source /opt/homebrew/share/antigen/antigen.zsh
antigen init ~/.antigenrc

# Prompt
if command -v starship >/dev/null 2>&1
then
    eval "$(starship init zsh)"
fi

# PATH aliases are set here because .zshenv is loaded too early
export PATH="/Users/msi/.local/bin:$PATH"
export PATH="$HOME/bin:$PATH"
export PATH="$HOME/go/bin:$PATH"

# Oh My ZSH!
ZSH_COMPDUMP="$ZSH_CACHE_DIR/.zcompdump"
CASE_SENSITIVE="true"
# HYPHEN_INSENSITIVE="true"
# DISABLE_LS_COLORS="true"
DISABLE_UPDATE_PROMPT="true"
# DISABLE_AUTO_TITLE="true"
# ENABLE_CORRECTION="true"
COMPLETION_WAITING_DOTS="false"
# ZSH_DISABLE_COMPFIX="true"
HIST_STAMPS="yyyy-mm-dd"

# Zsh (history)
unsetopt share_history
unsetopt inc_append_history
setopt autopushd
setopt inc_append_history_time
setopt hist_no_store
setopt hist_ignore_all_dups
setopt hist_find_no_dups
setopt hist_reduce_blanks
setopt hist_beep
bindkey "^X^_" redo

# Aliases
alias hsync="fc -RI"
alias clock="tty-clock -c"
alias p="pnpm"
alias y="yarn"
alias lsa='gls -lah --hyperlink=always --color=auto'
alias l='gls -lah --hyperlink=always --color=auto'
alias ll='gls -lh --hyperlink=always --color=auto'
alias la='gls -lAh --hyperlink=always --color=auto'
alias tailscale="/Applications/Tailscale.app/Contents/MacOS/Tailscale"

if command -v add-osc-8-hyperlink >/dev/null 2>&1
then
    alias gss='git status --short | add-osc-8-hyperlink'
fi

if [[ -f ~/.zshrc.local ]]; then
  source ~/.zshrc.local
fi
