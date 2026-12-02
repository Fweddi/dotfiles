#!/usr/bin/env bash
# Link personal config into your home directory.
# Run this from the dotfiles repo root, on a Mac.
set -euo pipefail

mkdir -p ~/.config/devenv
ln -sf "$PWD/home/.config/devenv/devenv.yaml" ~/.config/devenv/devenv.yaml

mkdir -p ~/.local/bin
ln -sf "$PWD/bin/copilot-image-paste" ~/.local/bin/copilot-image-paste

mkdir -p ~/.hammerspoon
ln -sf "$PWD/home/.hammerspoon/init.lua" ~/.hammerspoon/init.lua

ln -sf "$PWD/bin/figma-sync" ~/.local/bin/figma-sync

ln -sf "$PWD/bin/voice-listener" ~/.local/bin/voice-listener
ln -sf "$PWD/bin/clipboard-listener" ~/.local/bin/clipboard-listener
ln -sf "$PWD/bin/keep-awake-listener" ~/.local/bin/keep-awake-listener
ln -sf "$PWD/bin/host-listeners" ~/.local/bin/host-listeners
