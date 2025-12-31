# Cory's Dotfiles

```bash
dotfiles add ~/.config/nvim

# pull down for new machine
# Clone your dotfiles
git clone --bare git@github.com:yourusername/dotfiles.git $HOME/.dotfiles

# Set up the alias temporarily
alias dotfiles='/usr/bin/git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME'

# Backup existing dotfiles if they conflict
mkdir -p ~/.dotfiles-backup
dotfiles checkout 2>&1 | grep -E "\s+\." | awk '{print $1}' | xargs -I{} mv {} ~/.dotfiles-backup/{}

# Checkout your dotfiles
dotfiles checkout
dotfiles config --local status.showUntrackedFiles no

# Add the alias permanently
echo "alias dotfiles='/usr/bin/git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME'" >> ~/.bashrc
```
