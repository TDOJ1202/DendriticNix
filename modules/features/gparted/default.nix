{...}: {
  flake.nixosModules.gparted = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      gparted
    ];
  };
}
