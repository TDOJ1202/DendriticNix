{self, ...}: {
  flake.nixosModules.core = {pkgs, ...}: let
    modules = with self.nixosModules; [
      user
      bootloader
      imports
      nix
      locale
      hardware
    ];
  in {
    imports = modules;

    services = {
      openssh.enable = true;
    };

    environment.systemPackages = with pkgs; [
      vim
      unzip
      wget
    ];

    system.stateVersion = "25.05";
  };
}
