{self, ...}: {
  flake.nixosModules.core = {pkgs, ...}: let
    modules = with self.nixosModules; [
      user
      bootloader
      imports
    ];
  in {
    imports = modules;
  };
}
