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
- `bin/figma-sync`: linked to `~/.local/bin` (host and container); after `gh auth login`, clones the private [Fweddi/figma-notes](https://github.com/Fweddi/figma-notes) repo (Figma team IDs, file tree, design system notes and `figma-tree`) to `~/figma-notes`
- `bin/host-listeners`: linked to `~/.local/bin` on the Mac; starts `voice-listener`, `clipboard-listener` and `keep-awake-listener` together in one terminal and stops them all on ctrl+c. Each can still be run on its own
- `bin/lib/host-listener.js`: the HTTP server, body reading and logging shared by `voice-listener`, `clipboard-listener` and `keep-awake-listener`, so each of them only defines its routes
- `bin/keep-awake-listener`: linked to `~/.local/bin` on the Mac; run it in a Mac terminal (Node 18+) to keep the Mac awake with `caffeinate -i` while the container asks for it (port 8767, or `$KEEP_AWAKE_PORT`); a hold lapses after two minutes unless renewed
- `bin/systemd-inhibit`: linked to `~/.local/bin` in the container; stands in for the real command that Copilot CLI's `/keep-alive` (`/caffeinate`) runs, and asks the keep-awake-listener to keep the Mac awake
- `bin/clipboard-listener`: linked to `~/.local/bin` on the Mac; run it in a Mac terminal (Node 18+) to put text sent from the container on the Mac clipboard with `pbcopy`, for terminals that ignore OSC 52 such as IntelliJ's (port 8766, or `$CLIPBOARD_PORT`)
- `bin/voice-listener`: linked to `~/.local/bin` on the Mac; run it in a Mac terminal (Node 18+) to speak text sent from the container, using Kokoro running locally through mlx-audio (voice `bm_fable`, British male, by default) and falling back to macOS `say` if that fails. Install mlx-audio on the Mac with `uv tool install --force mlx-audio --prerelease=allow --python 3.12 --with 'misaki[en]' --with 'spacy<4' --with pip`; the first reply downloads the model. Optional settings in `~/.config/voice-listener/config.json`: `voice` (e.g. `bm_george`, or an American voice such as `af_heart` with `"langCode": "a"`), `speed`, `model`, `fallbackVoice`, `port`, `maxChars`
- `bin/speak`: linked to `~/.local/bin` in the container; `speak "text"` sends text to the voice-listener on the Mac (`speak --stop` cuts it off)
- `copilot/skills/handover/SKILL.md`: linked to `~/.copilot/skills/handover`; writes and reads session handover notes in `~/vault`, which must be a bind mount of a folder from the Mac added to the devcontainer's `mounts` (for example `{"source": "/Users/freddie_preece/Documents/Obsidian/Handovers", "target": "/home/vscode/vault", "type": "bind"}`)
- `copilot/skills/voice-tutor/SKILL.md`: linked to `~/.copilot/skills/voice-tutor`; spoken replies via `speak`, on when you ask for voice mode and off on "voice off"
- `bin/oauth-callback`: linked to `~/.local/bin` in the container; run it in a second terminal while a login such as `/mcp` is waiting, paste the failed redirect URL from the browser, and it sends it to the local callback listener
- `bin/xclip`: linked to `~/.local/bin` in the container; copies stdin to the Mac clipboard through the clipboard-listener, falling back to OSC 52 (no display needed), so `gh auth login` can copy its one-time code
- `home/.hammerspoon/init.lua`: linked to `~/.hammerspoon/init.lua`; binds Cmd-V in Ghostty and VS Code to the script (`brew install --cask hammerspoon`, then grant it Accessibility access)
- `install-devcontainer.sh`: run by devenv inside the container
- `install-host.sh`: run once on the host