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

# Claude Code's Bash tool runs zsh: make unquoted $var word-split and
# unmatched globs (e.g. `?` in URLs) pass through literally, like bash
if [[ -n $CLAUDECODE ]]; then
    setopt sh_word_split
    unsetopt nomatch
fi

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

# Git: tidy the current repo, then list what still needs a manual look.
# `git worktree prune` must run before gbda/gbds: branches held by deleted
# worktrees are marked `+` and refused by `git branch -d/-D` until pruned.
# No omz aliases in here (gfa, gbg): antigen zcompiles this file in a shell
# where they aren't defined, so they'd never expand. Functions are fine.
gtidy() {
    git fetch --all --tags --prune --jobs=10 && git worktree prune && gbda && gbds && git gc || return
    print "\n== branches with gone upstream (gbgD to force-delete) =="
    LANG=C git branch -vv | grep ': gone\]'
    print "\n== worktrees =="
    git worktree list
}

if [[ -f ~/.zshrc.local ]]; then
  source ~/.zshrc.local
fi
