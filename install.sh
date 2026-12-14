#!/usr/bin/env bash
set -e

GITHUB_USER="FallingSakura"
REPO_NAME="dotfiles"
RAW_URL="https://raw.githubusercontent.com/${GITHUB_USER}/${REPO_NAME}/main"

# Install dependencies
if command -v apt-get >/dev/null 2>&1; then
    sudo apt-get update && sudo apt-get install -y zsh git curl
elif command -v dnf >/dev/null 2>&1; then
    sudo dnf install -y zsh git curl
elif command -v yum >/dev/null 2>&1; then
    sudo yum install -y zsh git curl
fi

# Install Antidote
if [ ! -d "$HOME/.antidote" ]; then
    git clone --depth=1 https://github.com/mattmc3/antidote.git "$HOME/.antidote"
fi

# Fetch config files
curl -fsSL "${RAW_URL}/.zshrc" -o "$HOME/.zshrc"
curl -fsSL "${RAW_URL}/.zsh_plugins.txt" -o "$HOME/.zsh_plugins.txt"
curl -fsSL "${RAW_URL}/.p10k.zsh" -o "$HOME/.p10k.zsh"

# Set default shell
sudo chsh -s "$(which zsh)" "$USER" || chsh -s "$(which zsh)"

echo "Done. Run 'exec zsh' to start."
