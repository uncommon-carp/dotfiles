# Dotfiles

## Quick Setup on New Machine

```bash
# Clone dotfiles
git clone --bare git@github.com:yourusername/dotfiles.git $HOME/.dotfiles

# Set up alias
alias dotfiles='/usr/bin/git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME'

# Backup existing files
mkdir -p ~/.dotfiles-backup
dotfiles checkout 2>&1 | grep -E "\s+\." | awk '{print $1}' | xargs -I{} mv {} ~/.dotfiles-backup/{}

# Checkout and configure
dotfiles checkout
dotfiles config --local status.showUntrackedFiles no

# Make alias permanent
echo "alias dotfiles='/usr/bin/git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME'" >> ~/.bashrc
source ~/.bashrc
```

## Managing Dotfiles

```bash
# Add new config
dotfiles add ~/.config/something

# Commit changes
dotfiles commit -m "Update config"
dotfiles push

# Check status
dotfiles status
```
