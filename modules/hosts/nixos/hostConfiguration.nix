{...}: {
  flake.nixosModules.hostConfiguration = {pkgs, ...}: {
    networking = {
      interfaces.enp5s0.wakeOnLan.enable = true;
      hostName = "nixos";
    };

    environment.systemPackages = with pkgs; [
      lutris
      heroic
      calibre
      sops
    ];
  };
}
