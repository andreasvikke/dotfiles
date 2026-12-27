# dotfiles

This repository contains configuration files and scripts to set up a development environment on Linux systems, specifically tailored for Manjaro distribution. It includes dotfiles, package requirements, and installation scripts for various tools and applications.

## Features
- **Dotfiles**: Configuration files for tools like `fish`, `git`, `kitty`, `starship`, and `btop`.
- **Package Management**: Lists of required packages for Manjaro, including GUI and CLI tools.
- **Automation**: Scripts to automate the installation of packages, repositories, and configurations.
- **GNOME Customization**: Scripts to install GNOME extensions and set up keybindings if needed.
- **Testing**: Docker-based testing scripts to validate the setup on different distributions.

## How To Install
1. Download the repository as a ZIP file manually or clone it using Git:
   ```
   git clone https://github.com/andreasvikke/dotfiles.git
   ```
2. Extract the ZIP file or navigate to the cloned repository.
3. Run the install script with the desired flags:
   ```
   ./install.sh -i -g -h
   ```
   - `-i`: Install packages and set up the environment.
   - `-g`: Install GUI-related packages and configurations.
   - `-h`: Install Hyperland packages and configurations.

## Repository Structure
- `.home/`: Contains dotfiles and configuration files for various tools.
  - `.config/fish/`: Fish configuration, aliases, completions, and helper functions.
  - `.gitconfig`: Git configuration with aliases and signing setup.
  - `.config/`: Configuration files for `btop`, `kitty`, and `starship`.
- `.extra/`: Lists of required packages for different distributions and package managers.
  - `req.aur`: AUR packages for Manjaro.
  - `req.aur.gui`: AUR GUI packages for Manjaro.
  - `req.aur.hypr`: AUR packages for Manjaro to setup hyprland.
  - `req.pacman`: Packages for Manjaro.
  - `req.pacman.gui`: GUI packages for Manjaro.
  - `req.pacman.hypr`: Packages for Manjaro to setup hyprland.
- `install.sh`: Main installation script for setting up the environment.

## Key Scripts
- **`install.sh`**: Automates the installation of packages, GUI tools, and GNOME extensions. It also sets up Fish and firewall rules.
- **Fish**: The CLI installer installs Fish and selects it as the login shell after copying the dotfiles.

## Customizations
- **Fish**: Includes aliases, keybindings, completions, and built-in syntax highlighting.
- **Git**: Configured with aliases, signing keys, and credential storage.
- **Kitty**: Customized terminal with the Nord theme.
- **Starship**: Configured prompt with a custom format and color palette.

## Notes
- The scripts are designed to be idempotent, meaning they can be run multiple times without causing issues.
- Some scripts require `sudo` privileges to install system-wide packages and configurations.

## Fish shell

Fish uses the existing Starship prompt configuration and includes syntax highlighting
and searchable history (Ctrl+R). Ctrl+B searches local Git branches using fzf and
switches to the selected branch. Existing aliases and the `swiss` helper are ported.
The helper still starts Zsh inside the netshoot container.

Put additional Fish configuration in `~/.extrarc.fish`. Convert any personal
`~/.extrarc` settings to Fish syntax; Fish does not source the old file.
Oh My Zsh plugin aliases and Zsh history are not automatically imported.

For an existing installation, install `fish` with your package manager, copy
`.home/.config/fish/` to `~/.config/fish/`, and apply the Kitty `shell fish` setting.
Run `chsh -s /usr/bin/fish` to change your login shell, then log out and back in.

## Hyprland 0.57+

The entry point is `~/.config/hypr/hyprland.lua`. Modules under `hypr/lua/`
configure settings, monitors, animations, rules, shortcuts, startup, and theme colors.
Hypridle, Hyprlock, and Hyprpaper still use their own `.conf` formats.
Matugen generates `hypr/lua/colors.lua`.

Alt+arrows focuses windows; Alt+Super+arrows swaps windows (the old Alt+Alt
shortcut conflicted with focus). Super+D extends displays and Super+M mirrors.
XF86ScreenSaver locks the session. XF86Calculator opens GNOME Calculator;
XF86Tools opens network settings. Ctrl+Alt+number moves all current-workspace
windows to that workspace. Alt+Ctrl+K shows the live shortcut list.

Validate before deployment:

```bash
Hyprland --verify-config -c "$PWD/.home/.config/hypr/hyprland.lua"
```
