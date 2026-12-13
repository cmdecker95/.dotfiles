#!/bin/zsh
set -e

echo "🔧🔧🔧"

# Homebrew
if ! command -v brew >/dev/null; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

eval "$(/opt/homebrew/bin/brew shellenv)"
brew bundle --file "$HOME/.dotfiles/Brewfile"

# Configs
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
mkdir -p "$XDG_CONFIG_HOME/ghostty" "$XDG_CONFIG_HOME/herdr"

touch "$HOME/.hushlogin"
ln -sfn "$HOME/.dotfiles/.gitconfig" "$HOME/.gitconfig"
ln -sfn "$HOME/.dotfiles/.zprofile" "$HOME/.zprofile"
ln -sfn "$HOME/.dotfiles/.zshrc" "$HOME/.zshrc"

ln -sfn "$HOME/.dotfiles/config.ghostty" "$XDG_CONFIG_HOME/ghostty/config"
ln -sfn "$HOME/.dotfiles/config.ghostty" "$XDG_CONFIG_HOME/ghostty/config.ghostty"
ln -sfn "$HOME/.dotfiles/herdr.toml" "$XDG_CONFIG_HOME/herdr/config.toml"
ln -sfn "$HOME/.dotfiles/starship.toml" "$XDG_CONFIG_HOME/starship.toml"

# Neovim
if [[ ! -d "$XDG_CONFIG_HOME/nvim" ]]; then
  git clone git@github.com:cmdecker95/nvim.git "$XDG_CONFIG_HOME/nvim"
fi

echo "🎉🎉🎉"
