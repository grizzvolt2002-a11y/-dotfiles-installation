#!/usr/bin/env bash

SRC_SPEC = "$DIR/spectrwm/linux"
# SRC_BSP = bspwm/
SRC_DMENU = "$DIR/dmenu/"
# SRC_DWM = dwm/
# SRC_DWMBLOCKS = dwmblocks/
#SRC_DZEN = "$DIR/dzen/"
# SRC_SXHKD = sxhkd/
# SRC_XDO = xdo/
SRC_XTITLE = "$DIR/xtitle/"
# SRC_CLIPMENUD = clipmenud/
# SRC_ClIPNOTIFY = clipnotify/
SRC_DOTFILES = "$DIR/dotfiles/"
DOTFILES_DIR="$HOME/dotfiles"
CONFIG_DIR="$HOME/.config"
# TODO
# [ ] - finish script
# [ ] - test script
# [ ] - bash script for multi-monitor setups

## Global Variables
# DIR = pwd
# # Set DIR to the base directory of the script
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export DIR

echo "Base directory set to: $DIR"
# pkgs-arc = packages to be installed (dependencies) - Arch
# pkgs-deb = packages to be installed (dependencies) - debian
sudo dnf install dnf5

# Add Non Free Repos
sudo dnf install https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm

pkgs_fed = "luarocks neovim nodejs kitty stow git wget curl xdotool nitrogen lxappearance picom sxhkd"
pkgs_fed_grp-compile = sudo dnf groupinstall "Development Tools"
pkgs_fed_compile = "pkg-config libX11-devel libXft-devel libXinerama-devel libXrandr-devel libXpm-devel freetype-devel cairo-devel pango-devel libxcb-devel xcb-util-devel libXcursor-devel xcb-util-wm-devel"
sudo dnf5 install $pkgs_fed $pkgs_fed_grp_compile $pkgs_fed_compile

# Install repos
git clone https://gitlab.com/cuauhtlios/bin.git
git clone https://github.com/conformal/spectrwm.git
git clone https://gitlab.com/shastenm/dmenu-solarized.git
git clone https://github.com/baskerville/xtitle.git
git clone https://gitlab.com/shastenm/dotfiles.git
git clone https://gitlab.com/shastenm/wallpaper.git

# pkgs-sol = packages to be installed (dependencies) - solus
# pkgs-voi = packages to be installed (dependencies) - void
# DISTRO = (the distro indicated)

#make local fonts dir
mkdir -p ~/.local/share/fonts/

# mv fonts to local dir
mv $DIR/fonts/* ~/.local/share/fonts/

# move bash script to ~/.local file (--force)
mv $DIR/bin ~/.local

# Compile Software
# spectrwm
cd $SRC_SPEC
make
sudo make install
cd $DIR

# Dmenu
cd $SRC_DMENU
make
sudo make clean install
cd $DIR

# xtitle
cd $SRC_XTITLE
make
sudo make install

# dzen
sudo dnf install $DIR/dzen2.rpm

# .cargo/env
mkdir $HOME/.cargo
touch $HOME/.cargo/env

# Starship
curl -sS https://starship.rs/install.sh | sh

mv wallpaper ~/Pictures
# Remove existing dot dirs and files
#

# Ensure dotfiles directory exists
if [[ ! -d "$DOTFILES_DIR" ]]; then
  echo "Dotfiles directory not found: $DOTFILES_DIR"
  exit 1
fi

# Function to remove conflicting files and directories
remove_conflicts() {
  local target_path="$1"
  if [[ -e "$target_path" || -L "$target_path" ]]; then
    echo "Removing: $target_path"
    rm -rf "$target_path"
  fi
}

# Remove conflicting dotfiles in $HOME
echo "Checking for conflicts in $HOME..."
for item in "$DOTFILES_DIR"/*; do
  dotfile=".$(basename "$item")"
  remove_conflicts "$HOME/$dotfile"
done

# Remove conflicting files and directories in .config
if [[ -d "$DOTFILES_DIR/.config" ]]; then
  echo "Checking for conflicts in $CONFIG_DIR..."
  for item in "$DOTFILES_DIR/.config/"*; do
    config_file="$CONFIG_DIR/$(basename "$item")"
    remove_conflicts "$config_file"
  done
fi

mv dotfiles $HOME
cd $HOME/dotfiles
stow .
