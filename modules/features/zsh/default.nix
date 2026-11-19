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
        vi = lib.getExe self'.packages.nvim;
        cat = lib.getExe pkgs.bat;
        nrs = "sudo nixos-rebuild switch --impure --flake .";
        nfu = "nix flake update";
        lg = "lazygit";
      };

      # Sets ctrl+ArrowKey to move left/right respectively
      zshrc.content = ''
        				bindkey "^[[1;5D" backward-word
                bindkey "^[[1;5C" forward-word
      '';
    };
  };
}
