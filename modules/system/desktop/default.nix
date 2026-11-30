{
  self,
  moduleWithSystem,
  ...
}: {
  flake.nixosModules.desktop = moduleWithSystem ({pkgs, ...}: let
    modules = with self.nixosModules; [
      core
      sddm-autologin
      networking
      audio
      KDE
      onePassword
      systemTheme
      vesktop
    ];
  in {
    imports = modules;

    fonts.packages = with pkgs; [
      nerd-fonts.jetbrains-mono
    ];
  });
}
