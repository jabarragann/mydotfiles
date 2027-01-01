## Path to local executables
export PATH="$HOME/.local/bin:$PATH"

## General ZSH options
# Allow comment in interactive shells.
setopt INTERACTIVE_COMMENTS 

## Homebrew (macOS): prepend so brew tools (e.g. bash 5.x) beat the system
## versions that macOS' path_helper would otherwise put first. No-op on Linux.
[[ -x /opt/homebrew/bin/brew ]] && eval "$(/opt/homebrew/bin/brew shellenv)"

## History
# Resources: https://github.com/rothgar/mastering-zsh/blob/master/docs/config/history.md

HISTFILE=~/.zsh_history
HISTSIZE=100000
SAVEHIST=100000

# Do not write a duplicate event to the history file.
setopt HIST_SAVE_NO_DUPS
# Append to history instead of overwriting
setopt APPEND_HISTORY
# Share history between terminals
# setopt SHARE_HISTORY # I tried it but I didn't like it.

# Don't save duplicates
setopt HIST_IGNORE_ALL_DUPS
# Ignore commands starting with a space
setopt HIST_IGNORE_SPACE
# Save commands immediately
setopt INC_APPEND_HISTORY


## Autocomplete
autoload -U compinit && compinit
zstyle ':completion:*' menu select
zmodload zsh/complist
bindkey -M menuselect 'h' vi-backward-char
bindkey -M menuselect 'k' vi-up-line-or-history
bindkey -M menuselect 'l' vi-forward-char
bindkey -M menuselect 'j' vi-down-line-or-history

## Sources
source $HOME/mydotfiles/aliases/aliases.sh
source $HOME/mydotfiles/nnn/nnnrc.sh
source $HOME/mydotfiles/tmux/kitty_is_tmux.sh

## Functions
prose_diff() {
    if [[ "$1" == "help" || "$1" == "--help" ]]; then
    cat <<'EOF'
USAGE: prose_diff <from> <to> -- <filename>

Staging area -> working tree
  prose_diff -- filename

Last commit -> working tree
   prose_diff HEAD -- filename

Last commit -> staging area
   prose_diff --staged -- filename
    
Between two commits
  prose_diff HEAD~1 HEAD -- filename
EOF
    return
  fi

  git -c color.diff.old="red strike" -c color.diff.new="green ul" \
    diff --word-diff=color \
    --word-diff-regex='[[:alnum:]]+|[^[:space:]]' -U9999 "$@"
}

## Prompt
source ~/mydotfiles/zsh/zshprompt.zsh

## Tools

## Autojump
# Homebrew installation
[[ -f /opt/homebrew/etc/profile.d/autojump.sh ]] && source /opt/homebrew/etc/profile.d/autojump.sh
# Linux ubuntu installation
[[ -f /usr/share/autojump/autojump.sh ]] && source /usr/share/autojump/autojump.sh

## Zsh plugins -> vim-mode
function zvm_config() {
  ZVM_LINE_INIT_MODE=$ZVM_MODE_INSERT
  ZVM_VI_INSERT_ESCAPE_BINDKEY=jk

  # ZVM_SYSTEM_CLIPBOARD_ENABLED=true
  ZVM_VI_EDITOR=nvim
}

# vim-mode overrides the keymaps during its own init (which runs after .zshrc),
# so anything we want to keep has to be rebound from this hook.
function zvm_after_init() {
  bindkey -M viins '^R' fzf-history-widget
  bindkey -M vicmd '^R' fzf-history-widget

  # Go to previous/next history item with ^P/^N, instead of moving by line
  # within a multiline buffer (the default up/down-line-or-history).
  bindkey -M viins '^P' up-history
  bindkey -M viins '^N' down-history
  bindkey -M vicmd '^P' up-history
  bindkey -M vicmd '^N' down-history

  # Alt+Enter inserts a literal newline instead of accepting the line, so
  # multiline commands can be typed by hand. (vim-mode leaves this key alone,
  # but keep it here with the rest.)
  bindkey -M viins '^[^M' self-insert-unmeta
}

source ~/.zsh/plugins/zsh-vi-mode/zsh-vi-mode.plugin.zsh

## FZF
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

source $HOME/mydotfiles/fzf/fzf_config.sh
