# -------------------------------
# ~/.zshrc - Clean & functional Zsh setup
# -------------------------------

# Enable Powerlevel10k instant prompt (if exists)
 if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
 source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# -------------------------------
# Basic completion
# -------------------------------
autoload -U compinit
zstyle ':completion:*' menu select
zmodload zsh/complist
compinit
_comp_options+=(globdots)  # Include hidden files

# -------------------------------
# Aliases
# -------------------------------
alias rm='rm -I'
alias mv='mv -i'
alias cp='cp -i'

alias ll='ls -alhF'
alias lt='ls -hFT'
alias grep='grep --color=auto'
alias sudo='sudo '
alias checkupdates='checkupdates && paru -Qua'
alias config='/usr/bin/git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME'
alias lzconf='lazygit --git-dir=$HOME/.dotfiles --work-tree=$HOME'
alias j="z"
alias ji="zi"
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias icat="kitty +kitten icat"
alias du="du -h"


# -------------------------------
# Functions
# -------------------------------
confup() {
  config commit -m "update" && config push
}

aliasexp() {
  if [[ $ZSH_VERSION ]]; then
    [ ${aliases[$1]+x} ] && printf '%s\n' "${aliases[$1]}" && return
  else
    [ "${BASH_ALIASES[$1]+x}" ] && printf '%s\n' "${BASH_ALIASES[$1]}" && return
  fi
  false
}

gitrelease() {
  MASTER=$(git symbolic-ref refs/remotes/origin/HEAD | sed 's@^refs/remotes/origin/@@')
  git push && git checkout $MASTER && git merge develop && git push && git checkout develop
}

lf() {
  tmp="$(mktemp)"
  command lf -last-dir-path="$tmp" "$@"
  if [ -f "$tmp" ]; then
      dir="$(cat "$tmp")"
      rm -f "$tmp"
      if [ -d "$dir" ] && [ "$dir" != "$(pwd)" ]; then
          cd "$dir"
      fi
  fi
}

ex () {
  if [ -f $1 ]; then
    case $1 in
      *.tar.bz2)   tar xjf $1 ;;
      *.tar.gz)    tar xzf $1 ;;
      *.tar.xz)    tar xJf $1 ;;
      *.bz2)       bunzip2 $1 ;;
      *.rar)       unrar x $1 ;;
      *.gz)        gunzip $1 ;;
      *.tar)       tar xf $1 ;;
      *.tbz2)      tar xjf $1 ;;
      *.tgz)       tar xzf $1 ;;
      *.zip)       unzip $1 ;;
      *.Z)         uncompress $1 ;;
      *.7z)        7z x $1 ;;
      *)           echo "'$1' cannot be extracted via ex()" ;;
    esac
  else
    echo "'$1' is not a valid file"
  fi
}

# -------------------------------
# Keybindings
# -------------------------------
bindkey -v
bindkey "^[[1;5C" forward-word
bindkey "^[[1;5D" backward-word
bindkey '^H' backward-kill-word
bindkey '^[[3;5~' kill-word
# Zsh visual mode
ZVM_KEYTIMEOUT=0.1
ZVM_VI_HIGHLIGHT_BACKGROUND=white
ZVM_VI_HIGHLIGHT_FOREGROUND=black
ZVM_VI_INSERT_ESCAPE_BINDKEY=jk

# Word selection style
autoload -U select-word-style
select-word-style bash

# -------------------------------
# History
# -------------------------------
HISTFILE=~/.zsh_history
HISTSIZE=10000000
SAVEHIST=10000000
KEYTIMEOUT=5

# -------------------------------
# Environment variables
# -------------------------------
export SHELL=/usr/bin/zsh

# -------------------------------
# Powerlevel10k
# -------------------------------
[[ -f ~/.powerlevel10k/powerlevel10k.zsh-theme ]] && source ~/.powerlevel10k/powerlevel10k.zsh-theme

# -------------------------------
# Plugins
# -------------------------------

ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.zsh/plugins}"

# Autosuggestions
[[ -f $ZSH_CUSTOM/zsh-autosuggestions/zsh-autosuggestions.zsh ]] && \
  source $ZSH_CUSTOM/zsh-autosuggestions/zsh-autosuggestions.zsh

# FZF tab completion
[[ -f $ZSH_CUSTOM/fzf-tab/fzf-tab.zsh ]] && \
  source $ZSH_CUSTOM/fzf-tab/fzf-tab.zsh

# History substring search
[[ -f $ZSH_CUSTOM/zsh-history-substring-search/zsh-history-substring-search.zsh ]] && \
  source $ZSH_CUSTOM/zsh-history-substring-search/zsh-history-substring-search.zsh

# Autopair
[[ -f /usr/share/zsh/plugins/zsh-autopair/autopair.zsh ]] && source /usr/share/zsh/plugins/zsh-autopair/autopair.zsh

# Vi mode
[[ -f /usr/share/zsh/plugins/zsh-vi-mode/zsh-vi-mode.plugin.zsh ]] && source /usr/share/zsh/plugins/zsh-vi-mode/zsh-vi-mode.plugin.zsh

# Autosuggestion settings (after vi-mode so bindings aren't clobbered)
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#6c7086'
ZSH_AUTOSUGGEST_STRATEGY=(history completion)
function zvm_after_init() {
  bindkey '^ ' autosuggest-accept       # Ctrl+Space to accept
  bindkey '^f' autosuggest-accept        # Ctrl+F to accept (like fish)
  bindkey '^[[A' history-substring-search-up
  bindkey '^[[B' history-substring-search-down
}

# Zoxide
eval "$(zoxide init zsh)"

# FZF-tab settings
zstyle ':fzf-tab:*' fzf-flags --height 40%
zstyle ':fzf-tab:complete:*:*' fzf-preview 'less ${(Q)realpath}'

# Catppuccin (optional, if installed)
[[ -f ~/.config/zsh/catppuccin-tty.sh ]] && source ~/.config/zsh/catppuccin-tty.sh

# Syntax highlighting (must be sourced before styles are set)
[[ -f $ZSH_CUSTOM/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] && \
  source $ZSH_CUSTOM/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Syntax highlighting colors — Catppuccin Mocha palette
ZSH_HIGHLIGHT_STYLES[default]='fg=#89b4fa'
ZSH_HIGHLIGHT_STYLES[command]='fg=#a6e3a1,bold'
ZSH_HIGHLIGHT_STYLES[builtin]='fg=#a6e3a1,bold'
ZSH_HIGHLIGHT_STYLES[alias]='fg=#a6e3a1,bold'
ZSH_HIGHLIGHT_STYLES[function]='fg=#a6e3a1'
ZSH_HIGHLIGHT_STYLES[precommand]='fg=#a6e3a1,underline'
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#f38ba8,bold'
ZSH_HIGHLIGHT_STYLES[reserved-word]='fg=#f9e2af'
ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#94e2d5'
ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#94e2d5'
ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument]='fg=#94e2d5'
ZSH_HIGHLIGHT_STYLES[path]='fg=#89b4fa,underline'
ZSH_HIGHLIGHT_STYLES[globbing]='fg=#f5c2e7'
ZSH_HIGHLIGHT_STYLES[single-hyphen-option]='fg=#f9e2af'
ZSH_HIGHLIGHT_STYLES[double-hyphen-option]='fg=#f9e2af'
ZSH_HIGHLIGHT_STYLES[commandseparator]='fg=#f5c2e7'
ZSH_HIGHLIGHT_STYLES[command-substitution-delimiter]='fg=#cba6f7'
ZSH_HIGHLIGHT_STYLES[redirection]='fg=#f5c2e7'
ZSH_HIGHLIGHT_STYLES[comment]='fg=#585b70,italic'


# Set CUDA environment
export PATH=/usr/local/cuda-12.8/bin:$PATH
export LD_LIBRARY_PATH=/usr/local/cuda-12.8/lib64:$LD_LIBRARY_PATH


# -------------------------------
# End of file
# -------------------------------

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh


source /opt/ros/humble/setup.zsh
source /usr/share/colcon_argcomplete/hook/colcon-argcomplete.zsh

[[ -f ~/MT/ros2_ws/install/setup.zsh ]] && source ~/MT/ros2_ws/install/setup.zsh

eval "$(register-python-argcomplete3 ros2)"
eval "$(register-python-argcomplete3 colcon)"


[[ -f ~/rtk/install/local_setup.zsh ]] && source ~/rtk/install/local_setup.zsh

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$("$HOME/miniconda3/bin/conda" 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "$HOME/miniconda3/etc/profile.d/conda.sh" ]; then
        . "$HOME/miniconda3/etc/profile.d/conda.sh"
    else
        export PATH="$HOME/miniconda3/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<

export PATH="$HOME/.local/bin:$PATH"
alias fd=fdfind
export QT_QPA_PLATFORMTHEME=kde

# yazi: cd into last dir on exit
function y() {
  local tmp="$(mktemp -t yazi-cwd.XXXXXX)" cwd
  yazi "$@" --cwd-file="$tmp"
  IFS= read -r -d '' cwd < "$tmp"
  [ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && builtin cd -- "$cwd"
  rm -f -- "$tmp"
}
