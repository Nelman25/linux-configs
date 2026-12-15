# Dotfiles

Personal dotfiles managed with [GNU Stow](https://www.gnu.org/software/stow/).

## Package Layout

### Portable Packages (Omarchy / any Arch Linux system)

These packages are safe to deploy on Omarchy or any standard Arch Linux installation without colliding with desktop-environment or window-manager defaults:

| Package | Target | Notes |
| --- | --- | --- |
| `btop` | `~/.config/btop/` | System monitor config |
| `fastfetch` | `~/.config/fastfetch/` | Fastfetch config and custom ASCII art |
| `ghostty` | `~/.config/ghostty/` | Ghostty terminal config |
| `git` | `~/.gitconfig` | Git user, default branch, LFS, push config |
| `kitty` | `~/.config/kitty/` | Kitty terminal config |
| `scripts` | `~/.local/bin/` | Utility scripts (`panel-wifi`, `panel-bluetooth`, `screen-record`) |
| `ssh` | `~/.ssh/config` | Client SSH config only (private keys are never tracked) |
| `vscode` | `~/.config/Code/User/settings.json` | VS Code user settings |
| `yazi` | `~/.config/yazi/` | Yazi theme and Catppuccin Mocha flavor |
| `zsh` | `~/.zshrc`, `~/.p10k.zsh` | Zsh + Powerlevel10k configuration |

### Legacy EndeavourOS WM Packages

> **Warning — Do NOT stow these on Omarchy.**
> Omarchy manages its own Hyprland, Waybar/bar, and launcher configuration. Stowing `hypr`, `hyprpanel`, or `rofi` on Omarchy will conflict with or overwrite Omarchy's managed window manager setup.

- `hypr` — Legacy EndeavourOS Hyprland (`hyprland.conf`, `hyprland.lua`, `hyprlock.conf`, `hyprpaper.conf`)
- `hyprpanel` — Legacy EndeavourOS Hyprpanel config
- `rofi` — Legacy EndeavourOS Rofi themes

## Prerequisites

Install the following before deploying the portable packages:

- **GNU Stow** (`stow`)
- **Zsh** + **Oh My Zsh** (`~/.oh-my-zsh`)
- **Powerlevel10k** theme (`~/.oh-my-zsh/custom/themes/powerlevel10k`)
- **Zsh plugins**: `zsh-autosuggestions`, `zsh-syntax-highlighting`
- **eza** (`eza`, used by `ls` / `ll` / `la` aliases)
- **JetBrainsMono Nerd Font** (`ttf-jetbrains-mono-nerd`)

## Deployment

Clone this repository to `~/.dotfiles`, then deploy **only the portable packages** on Omarchy or a fresh Arch system:

```bash
cd ~/.dotfiles
stow btop fastfetch ghostty git kitty scripts ssh vscode yazi zsh
```

Once `zsh` is stowed, you can also run the built-in shell alias from anywhere:

```zsh
dots-deploy-portable
```

After stowing `ssh`, ensure strict SSH permissions are preserved:

```bash
chmod 700 ~/.ssh
chmod 600 ~/.dotfiles/ssh/.ssh/config
```

To deploy **all** packages (only on the legacy EndeavourOS Hyprland setup):

```zsh
dots-deploy
```

To remove symlinks for all packages:

```zsh
dots-reap
```
