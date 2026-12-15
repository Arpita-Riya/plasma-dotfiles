# plasma-dotfiles

My KDE Plasma 5.24 setup on Ubuntu 22.04 (X11).

## Screenshots

![Desktop](screenshots/desktop.png)

![Terminal](screenshots/terminal.png)

![Splash screen](screenshots/splash.png)

![Workspace switching](screenshots/workspace-switch.gif)

| Touchpad | Shortcuts |
|---|---|
| ![Touchpad](screenshots/touchpad.png) | ![Shortcuts](screenshots/shortcuts.png) |

## What's in here

| Path | What it is |
|---|---|
| `config/` | Plasma settings: panel, shortcuts, touchpad, KWin, theme |
| `shell/` | zsh config (`.zshrc`) and Powerlevel10k prompt (`.p10k.zsh`) |
| `kitty/` | kitty terminal config, with the Catppuccin Mocha theme (MIT, see `kitty/themes/LICENSE-catppuccin`) |
| `yazi/` | yazi file manager config, set up to feel like Dolphin (folders first, size and date columns) |
| `look-and-feel/` | Black Kuro splash screen by Jaelen (GPLv2+) |
| `wallpaper/` | Wallpaper (Phoenix theme by Charlie Henson) |
| `packages-snap.txt`, `packages-flatpak.txt` | Installed snap and flatpak apps |
| `install.sh` | copies the configs into `~/.config` and `~`, backing up the old ones |

## Setup highlights

- Panel at the bottom, windows from every workspace listed
- `Super+B` opens Chrome
- Slower desktop slide animation (`AnimationDurationFactor=2`)
- Touchpad: tap-to-click on, two-finger tap right-clicks, natural scrolling
- Trimmed-down app set: KWalletManager, Remmina, Thunderbird, Transmission and Firefox removed

## Install

```sh
git clone <repo-url> plasma-dotfiles
cd plasma-dotfiles
./install.sh
```

Log out and back in afterwards. The old files are saved in `~/.config/dotfiles-backup-<timestamp>/`.

## Author

Arpita Saha, arpitariya20@gmail.com
