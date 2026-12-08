{
  inputs,
  moduleWithSystem,
  ...
}: {
  flake.nixosModules.zsh = moduleWithSystem ({
    pkgs,
    self',
    ...
  }: {
    nixpkgs.overlays = [
      (final: prev: {
        zsh = self'.packages.zsh;
      })
    ];

    programs.zsh = {
      enable = true;
      enableCompletion = true;
      enableBashCompletion = true;
      autosuggestions.enable = true;
      syntaxHighlighting.enable = true;

      interactiveShellInit = ''
        zstyle ':completion:*' matcher-list "" 'm:{a-zA-Z}={A-Za-z}' 'r:|=*' 'l:|=* r:|=*'
      '';
    };
  });

  perSystem = {
    pkgs,
    lib,
    self',
    ...
  }: {
    packages.zsh = inputs.wrappers.wrappers.zsh.wrap {
      inherit pkgs;

      zshAliases = {
        ls = "${lib.getExe pkgs.lsd} -l";
        vi = lib.getExe self'.packages.nvim;
        cat = lib.getExe pkgs.bat;
        man = "man -P \"${lib.getExe pkgs.bat} -p\"";
        nrs = "nixos-rebuild switch --impure --flake . --sudo";
        nfu = "nix flake update";
        lg = "lazygit";
      };

      # Sets ctrl+ArrowKey to move left/right respectively
      zshrc.content = ''
        bindkey "^[[1;5D" backward-word
        bindkey "^[[1;5C" forward-word
                # Warp directory helper: `wd nix`, `wd nvim`, `wd servarr`
                wd() {
                  case "$1" in
                    nix) cd ~/DendriticNix/ ;;
                    nvim) cd ~/Projects/nvim/ ;;
                    servarr) cd ~/Projects/Servarr/ ;;
                    *)
                      print -u2 "wd: unknown directory '$1'"
                      return 1
                      ;;
                  esac
                }
      '';
    };
  };
}
