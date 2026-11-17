{
  self,
  moduleWithSystem,
  ...
}: {
  flake.nixosModules.gaming = moduleWithSystem ({pkgs, ...}: let
    modules = with self.nixosModules; [
      osu
			ViiZey
      opentabletdriver
      prism
    ];
  in {
    imports = modules;

    programs.steam = {
      enable = true;

      gamescopeSession.enable = true;

      extraCompatPackages = with pkgs; [
        proton-ge-bin
      ];

      extraPackages = with pkgs; [
        gamescope
      ];
    };

    services.resolved.enable = true;
  });
}
