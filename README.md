# nix-config

NixOS/home-manager configuration I use for my machines. I prefer to manage my dotfiles with home-manager to avoid having to rebuild after every change.

## Overview

```
hosts/                  NixOS configuration
    <hostname>          host-specific configuration
    common/disk         disko configuration
    common/global       defaults shared across all hosts
    common/optional     optional pkgs, services, etc.
    common/users/<user> user-specific configuration
```
```
users/                  home-manager configuration
    <user>/default.nix  defaults shared across all hosts
    <user>/<host>.nix   host-specific configuration
    <user>/programs     optional pkgs, services, etc. plus their dotfiles
```

## Stuff I use

For my desktop:

- hyprland
- waybar
- rofi
- foot
- swaync
- firefox
- brave
- zathura

For other stuff:

- fish
- yazi
- neovim
- texlive
