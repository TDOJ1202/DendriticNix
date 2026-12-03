# Dendritic Nix

## Installation steps:

Open:
`/etc/nixos/configuration.nix`

and add

`nix.settings.experimental-features = [ "nix-command" "flakes" ];`

#### Local Clone "." is the directory containing flake.nix

`sudo nixos-rebuild switch --impure --flake . --sudo`

#### Build from remote

`sudo nixos-rebuild switch --impure --flake "git+https://github.com/TDOJ1202/DendriticNix.git" --sudo`
