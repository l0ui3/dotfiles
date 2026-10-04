#!/bin/bash
# exit when any command fails
set -e

# Install Oh My ZSH
if [[ ! -e ~/.oh-my-zsh ]]; then
    echo "[*] Ready to install Oh-My-Zsh"
    echo "[!] Please re-run this script after Oh-My-Zsh is installed."
    read -p "Press Enter key to continue..."
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
    exit
fi

# Install fonts
echo "[*] Downloading fonts if not exists (MesloLGS NF)..."
if [[ ! -e "$HOME/Library/Fonts/MesloLGS NF Regular.ttf" ]]; then
    wget -q --show-progress -P $HOME/Library/Fonts/ https://github.com/romkatv/dotfiles-public/raw/master/.local/share/fonts/NerdFonts/MesloLGS%20NF%20Regular.ttf
fi
if [[ ! -e "$HOME/Library/Fonts/MesloLGS NF Bold.ttf" ]]; then
    wget -q --show-progress -P $HOME/Library/Fonts/ https://github.com/romkatv/dotfiles-public/raw/master/.local/share/fonts/NerdFonts/MesloLGS%20NF%20Bold.ttf
fi
if [[ ! -e "$HOME/Library/Fonts/MesloLGS NF Italic.ttf" ]]; then
    wget -q --show-progress -P $HOME/Library/Fonts/ https://github.com/romkatv/dotfiles-public/raw/master/.local/share/fonts/NerdFonts/MesloLGS%20NF%20Italic.ttf
fi
if [[ ! -e "$HOME/Library/Fonts/MesloLGS NF Bold Italic.ttf" ]]; then
    wget -q --show-progress -P $HOME/Library/Fonts/ https://github.com/romkatv/dotfiles-public/raw/master/.local/share/fonts/NerdFonts/MesloLGS%20NF%20Bold%20Italic.ttf
fi

# Custom GhosTTY configs
cp ../config/ghostty_config $HOME/.config/ghostty/config

# Install PowerLevel10K
echo "[*] Installing PowerLevel10K..."
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/themes/powerlevel10k
sed -i '' "s/^ZSH_THEME.*/ZSH_THEME=powerlevel10k\/powerlevel10k/g" ~/.zshrc

# Custom P10K Config
cp ../config/p10k.zsh ~/.p10k.zsh

# Install zoxide (replaces autojump) and direnv (replaces virtualenv-autodetect)
echo "[*] Installing zoxide and direnv..."
brew install zoxide direnv

# Install Oh-My-ZSH plugins
ZSH_PLUGINS_DIR=${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins
[[ -e $ZSH_PLUGINS_DIR/zsh-autosuggestions ]] || git clone --depth=1 https://github.com/zsh-users/zsh-autosuggestions $ZSH_PLUGINS_DIR/zsh-autosuggestions
[[ -e $ZSH_PLUGINS_DIR/fast-syntax-highlighting ]] || git clone --depth=1 https://github.com/zdharma-continuum/fast-syntax-highlighting.git $ZSH_PLUGINS_DIR/fast-syntax-highlighting
sed -i '' "s/^plugins=(.*)$/plugins=(zsh-autosuggestions fast-syntax-highlighting kube-ps1)/g" ~/.zshrc
grep -q 'ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE' ~/.zshrc || echo 'ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=#7A7A73"' >> ~/.zshrc

# zoxide: `j foo` jumps like autojump, `ji` for interactive
grep -q 'zoxide init' ~/.zshrc || echo 'eval "$(zoxide init zsh --cmd j)"' >> ~/.zshrc
# direnv: per-project env via .envrc (e.g. `source .venv/bin/activate`)
grep -q 'direnv hook' ~/.zshrc || echo 'eval "$(direnv hook zsh)"' >> ~/.zshrc

# Ghostty config location
echo 'XDG_CONFIG_HOME=~/.config' >> ~/.zshrc

# Always show kube context
sed -i '' '/^[^#]*typeset -g POWERLEVEL9K_KUBECONTEXT_SHOW_ON_COMMAND=/s/^/#/' ~/.p10k.zsh

