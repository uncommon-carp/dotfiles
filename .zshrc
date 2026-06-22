# ~/.zshrc: executed by zsh(1) for interactive shells

# History configuration
HISTCONTROL=ignoreboth
HISTSIZE=10000
HISTFILESIZE=20000
setopt appendhistory
setopt histignorealldups

# Enable recursive globbing with **
setopt globstar

# Make less more friendly for non-text input files
[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# Chroot identification
if [ -z "${debian_chroot:-}" ] && [ -r /etc/debian_chroot ]; then
  debian_chroot=$(cat /etc/debian_chroot)
fi

# Git branch function
parse_git_branch() {
  git branch 2>/dev/null | sed -e '/^[^*]/d' -e 's/* \(.*\)/(\1)/'
}

# Color prompt setup
case "$TERM" in
xterm-color | *-256color) color_prompt=yes ;;
esac

if [ "$color_prompt" = yes ]; then
  # Colorful prompt: user@host:cwd (git-branch) $
  PS1='${debian_chroot:+($debian_chroot)}%F{green}%n@%m%f:%F{blue}%1~%f%F{yellow}$(parse_git_branch)%f%# '
else
  PS1='${debian_chroot:+($debian_chroot)}%n@%m:%1~$(parse_git_branch)%# '
fi
unset color_prompt

# Set xterm title
case "$TERM" in
xterm* | rxvt*)
  PS1="%{%}0;${debian_chroot:+($debian_chroot)}%n@%m: %1~%{%}$PS1"
  ;;
esac

# Enable color support for ls and grep
if [ -x /usr/bin/dircolors ]; then
  test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
  alias ls='ls --color=auto'
  alias grep='grep --color=auto'
  alias fgrep='fgrep --color=auto'
  alias egrep='egrep --color=auto'
fi

# Source additional config files
for file in ~/.config/zsh/*; do
  [ -f "$file" ] && . "$file"
done

# Source zsh aliases if exists
if [ -f ~/.zsh_aliases ]; then
  . ~/.zsh_aliases
fi

# Enable completion
if [ -f /usr/share/zsh/vendor-completions ]; then
  fpath=(/usr/share/zsh/vendor-completions $fpath)
fi

autoload -Uz compinit
compinit

# NVM setup
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"
