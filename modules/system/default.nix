{self, ...}: {
  flake.nixosModules.system = {pkgs, ...}: let
    modules = with self.nixosModules; [
      user
      bootloader
      imports
    ];
  in {
    imports = modules;
  };
}
