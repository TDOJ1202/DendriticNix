{
  self,
  moduleWithSystem,
  ...
}: {
  flake.nixosModules.desktop = moduleWithSystem ({pkgs, ...}: let
    modules = with self.nixosModules; [
      core
      sddm
      networking
      audio
      KDE
      onePassword
    ];
  in {
    imports = modules;
  });
}
