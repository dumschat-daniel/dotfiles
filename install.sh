#!/usr/bin/env bash
set -e

# Base packages
sudo apt update
sudo apt install -y \
    zsh \
    git \
    curl \
    build-essential \
    pkg-config \
    libssl-dev
sudo apt install -y zsh

chsh -s "$(command -v zsh)"

# Install chezmoi
sh -c "$(curl -fsLS get.chezmoi.io)"
sudo mv ./bin/chezmoi /usr/local/bin/

# Apply dotfiles
chezmoi init --apply dumschat-daniel

sudo apt install rustup
# Install Rust
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y

# Load Rust into this shell
source "$HOME/.cargo/env"

rustup update stable

# Make zsh the default shell
chsh -s "$(which zsh)"

curl -sS https://starship.rs/install.sh | sh -y

curl -sSfL https://raw.githubusercontent.com/ajeetdsouza/zoxide/main/install.sh | sh

sudo apt install bat

cargo install sheldon
cargo install zoxide --locked

sudo apt install -y gpg

sudo mkdir -p /etc/apt/keyrings

curl -fsSL https://raw.githubusercontent.com/eza-community/eza/main/deb.asc \
  | sudo gpg --dearmor -o /etc/apt/keyrings/gierens.gpg

echo "deb [signed-by=/etc/apt/keyrings/gierens.gpg] http://deb.gierens.de stable main" \
  | sudo tee /etc/apt/sources.list.d/gierens.list > /dev/null

sudo chmod 644 /etc/apt/keyrings/gierens.gpg \
              /etc/apt/sources.list.d/gierens.list

sudo apt update
sudo apt install -y eza

sudo apt install -y fzf