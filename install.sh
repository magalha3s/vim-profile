#!/usr/bin/env bash
set -euo pipefail

# Colors
YELLOW='\033[1;33m'
GREEN='\033[0;32m'
NC='\033[0m' # No Color (reset)

# Ensure the script runs from the directory where it is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VIM_DIR="$HOME/.vim"

echo "Installing Vim configurations..."

# 1. Create required directories
mkdir -p "$VIM_DIR/autoload"

# 2. Automatically install vim-plug if it doesn't exist yet
if [ ! -f "$VIM_DIR/autoload/plug.vim" ]; then
    echo -e "${YELLOW}[WARN] vim-plug not found. Downloading...${NC}"
    curl -fLo "$VIM_DIR/autoload/plug.vim" --create-dirs \
        https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
fi

# 3. Back up existing files before replacing them
if [ -f "$HOME/.vimrc" ]; then
    echo -e "${YELLOW}[WARN] Existing .vimrc found. Backing up to ~/.vimrc.bak...${NC}"
    cp "$HOME/.vimrc" "$HOME/.vimrc.bak"
fi

if [ -d "$VIM_DIR/math" ]; then
    echo -e "${YELLOW}[WARN] Existing math snippets found. Backing up to ~/.vim/math.bak...${NC}"
    rm -rf "$VIM_DIR/math.bak"
    mv "$VIM_DIR/math" "$VIM_DIR/math.bak"
fi

# 4. Copy files (keeps the cloned repository intact)
cp "$SCRIPT_DIR/.vimrc" "$HOME/.vimrc"
cp -r "$SCRIPT_DIR/math" "$VIM_DIR/"

# 5. Automatically install plugins in headless mode
echo "Installing plugins..."
vim +PlugInstall +qall

echo -e "${GREEN}[SUCCESS] Installation complete!${NC}"
