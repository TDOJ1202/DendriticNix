{
  self,
  moduleWithSystem,
  ...
}: {
  flake.nixosModules.development = moduleWithSystem ({
    pkgs,
    unstablePkgs,
    ...
  }: let
    modules = with self.nixosModules; [
      git
      lazygit
      nvim
    ];
  in {
    imports = modules;
    environment.systemPackages = with pkgs; [
      unstablePkgs.opencode
      gearlever
    ];
  });
}
