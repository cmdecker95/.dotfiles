#!/bin/zsh
echo "🔧🔧🔧"

# install homebrew if not installed, then install brews from brefile
if ! command -v brew >/dev/null; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
eval "$(/opt/homebrew/bin/brew shellenv)"
brew bundle --file "$HOME/.dotfiles/Brewfile"

# Suppress macOS's "Last login" notice in new terminal sessions.
touch "$HOME/.hushlogin"

# plant configs on host
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
mkdir -p "$XDG_CONFIG_HOME/ghostty"
ln -sfn "$HOME/.dotfiles/config.ghostty" "$XDG_CONFIG_HOME/ghostty/config"
ln -sfn "$HOME/.dotfiles/config.ghostty" "$XDG_CONFIG_HOME/ghostty/config.ghostty"
ln -sfn "$HOME/.dotfiles/starship.toml" "$XDG_CONFIG_HOME/starship.toml"
ln -sfn "$HOME/.dotfiles/.zprofile" "$HOME/.zprofile"
ln -sfn "$HOME/.dotfiles/.zshrc" "$HOME/.zshrc"
ln -sfn "$HOME/.dotfiles/.tmux.conf" "$HOME/.tmux.conf"

# rice up tmux
if [ ! -d "$HOME/.tmux/plugins/tpm" ]; then
  git clone https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"
fi

# rice up nvim
if [ ! -d "$HOME/.config/nvim" ]; then
  git clone git@github.com:cmdecker95/nvim.git "$HOME/.config/nvim"
fi

echo "🎉🎉🎉"
