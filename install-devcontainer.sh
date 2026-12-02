#!/usr/bin/env bash
# Run by devenv inside the devcontainer, from this repo's root.
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"

sudo apt-get update -y
sudo apt-get install -y vim

# The Debian ~/.bashrc sources ~/.bash_aliases if it exists.
cp "$DOTFILES_DIR/home/.bash_aliases" ~/.bash_aliases

# Copilot CLI reads global instructions from here.
mkdir -p ~/.copilot
ln -sf "$DOTFILES_DIR/copilot/copilot-instructions.md" ~/.copilot/copilot-instructions.md

# Copilot CLI also loads every *.instructions.md in this directory.
mkdir -p ~/.copilot/instructions
ln -sf "$DOTFILES_DIR/copilot/instructions/writing-style.instructions.md" ~/.copilot/instructions/writing-style.instructions.md

# Copilot CLI loads personal skills from here.
mkdir -p ~/.copilot/skills
ln -sfn "$DOTFILES_DIR/copilot/skills/simplify-goal" ~/.copilot/skills/simplify-goal
ln -sfn "$DOTFILES_DIR/copilot/skills/socratic-tutor" ~/.copilot/skills/socratic-tutor
ln -sfn "$DOTFILES_DIR/copilot/skills/handover" ~/.copilot/skills/handover
ln -sf "$DOTFILES_DIR/copilot/mcp-config.json" ~/.copilot/mcp-config.json

# gh and others copy to the clipboard via xclip, which can't work without a display.
mkdir -p ~/.local/bin
ln -sf "$DOTFILES_DIR/bin/xclip" ~/.local/bin/xclip

# Figma data lives in a private repo, so it is fetched after `gh auth login` by running `figma-sync`.
ln -sf "$DOTFILES_DIR/bin/figma-sync" ~/.local/bin/figma-sync

# Handover notes live in the private Fweddi/handovers repo, which `handover-sync` clones to ~/handovers.
ln -sf "$DOTFILES_DIR/bin/handover-sync" ~/.local/bin/handover-sync

# `oauth-callback` finishes an OAuth login when the browser's redirect can't reach the container.
ln -sf "$DOTFILES_DIR/bin/oauth-callback" ~/.local/bin/oauth-callback

# `speak` plays text on the Mac through the voice-listener; the voice-tutor skill uses it.
ln -sf "$DOTFILES_DIR/bin/speak" ~/.local/bin/speak
ln -sfn "$DOTFILES_DIR/copilot/skills/voice-tutor" ~/.copilot/skills/voice-tutor

# Copilot CLI's /keep-alive runs systemd-inhibit; this stand-in keeps the Mac awake through the keep-awake-listener instead.
ln -sf "$DOTFILES_DIR/bin/systemd-inhibit" ~/.local/bin/systemd-inhibit
