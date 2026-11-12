# dotfiles

Personal dotfiles, installed into dev containers via [guardian/devenv](https://github.com/guardian/devenv). Based on [guardian/dotfiles](https://github.com/guardian/dotfiles).

On the host, run `./install-host.sh` from the repo root to link `~/.config/devenv/devenv.yaml`, then run `devenv generate` in a project and rebuild the container using `.devcontainer/user/devcontainer.json`.

## Contents

- `home/.config/devenv/devenv.yaml`: personal devenv config (plugins and this dotfiles repo)
- `home/.bash_aliases`: shell settings copied into the container
- `copilot/copilot-instructions.md`: linked to `~/.copilot/copilot-instructions.md` (global Copilot CLI instructions)
- `copilot/instructions/writing-style.instructions.md`: linked to `~/.copilot/instructions/`; copied from [guardian/agentsy](https://github.com/guardian/agentsy/blob/main/instructions/writing-style.instructions.md)
- `copilot/skills/simplify-goal/SKILL.md`: linked to `~/.copilot/skills/simplify-goal`; copied from [guardian/agentsy](https://github.com/guardian/agentsy/blob/main/skills/simplify-goal/SKILL.md)
- `copilot/skills/socratic-tutor/SKILL.md`: linked to `~/.copilot/skills/socratic-tutor`; copied from [janestreet/agent_skills](https://github.com/janestreet/agent_skills/blob/master/socratic-tutor/SKILL.md) (MIT licence)
- `copilot/mcp-config.json`: linked to `~/.copilot/mcp-config.json` (Figma MCP server; OAuth login is still needed in each new container)
- `bin/copilot-image-paste`: linked to `~/.local/bin`; pastes a clipboard image into Copilot CLI running in a devcontainer (needs Ghostty with `macos-applescript = true`, and `brew install pngpaste`)
- `bin/figma-tree`: linked to `~/.local/bin`; lists every folder and file below the given Figma team IDs (needs `FIGMA_TOKEN` with `folders:read`, and `jq`)
- `bin/xclip`: linked to `~/.local/bin` in the container; copies stdin to the host clipboard via OSC 52 (no display needed), so `gh auth login` can copy its one-time code
- `figma/team-ids-*.txt`: Figma team IDs per workspace (P&E: 29 teams, copied from the directory page's LiveGraph websocket); use with `figma-tree $(cat figma/team-ids-pe.txt)`. `948177472674418059` is "00 Source: The Guardian Design system"
- `home/.hammerspoon/init.lua`: linked to `~/.hammerspoon/init.lua`; binds Cmd-V in Ghostty and VS Code to the script (`brew install --cask hammerspoon`, then grant it Accessibility access)
- `install-devcontainer.sh`: run by devenv inside the container
- `install-host.sh`: run once on the host