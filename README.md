# Dendritic Nix

## Installation steps:

Open:
`/etc/nixos/configuration.nix`

and add `nix.settings.experimental-features = [ "nix-command" "flakes" ];`

#### Local Clone, . is the directory containing flake.nix

`sudo nixos-rebuild switch --impure --flake .`

#### Build from remote

`sudo nixos-rebuild switch --impure --flake "git+https://github.com/TDOJ1202/DendriticNix.git"`

## Flatpak

`flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo`

### Roblox

`flatpak install flathub org.vinegarhq.Sober`

`flatpak run org.vinegarhq.Sober`
