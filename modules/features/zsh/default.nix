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
      syntaxHighlighting.enable = true;
    };
  });

  perSystem = {
    pkgs,
    lib,
    ...
  }: {
    packages.zsh = inputs.wrappers.wrappers.zsh.wrap {
      inherit pkgs;

      zshAliases = {
        vi = lib.getExe pkgs.neovim;
        cat = lib.getExe pkgs.bat;
        nrs = "sudo nixos-rebuild switch --impure --flake .";
        lg = "lazygit";
      };
    };
  };
}
