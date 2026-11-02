# dotfiles

Personal dotfiles, installed into dev containers via [guardian/devenv](https://github.com/guardian/devenv). Based on [guardian/dotfiles](https://github.com/guardian/dotfiles).

On the host, run `./install-host.sh` from the repo root to link `~/.config/devenv/devenv.yaml`, then run `devenv generate` in a project and rebuild the container using `.devcontainer/user/devcontainer.json`.

## Contents

- `home/.config/devenv/devenv.yaml`: personal devenv config (plugins and this dotfiles repo)
- `home/.bash_aliases`: shell settings copied into the container
- `copilot/copilot-instructions.md`: linked to `~/.copilot/copilot-instructions.md` (global Copilot CLI instructions)
- `install-devcontainer.sh`: run by devenv inside the container
- `install-host.sh`: run once on the host