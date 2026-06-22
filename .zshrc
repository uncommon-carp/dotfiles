# ~/.zshrc: executed by zsh(1) for interactive shells

# History configuration
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=20000
setopt appendhistory
setopt hist_ignore_all_dups
setopt hist_ignore_space
setopt share_history

# Globbing
setopt extended_glob

# Git branch for prompt
parse_git_branch() {
  git branch 2>/dev/null | sed -e '/^[^*]/d' -e 's/* \(.*\)/(\1)/'
}

# Allow command substitution in prompt
setopt prompt_subst

# Prompt
PS1='%F{green}%n@%m%f:%F{blue}%1~%f%F{yellow}$(parse_git_branch)%f%# '

# Set xterm title
case "$TERM" in
xterm* | rxvt*)
  precmd() { print -Pn "\e]0;%n@%m: %1~\a" }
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

# Completion
autoload -Uz compinit
compinit

# NVM setup
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
