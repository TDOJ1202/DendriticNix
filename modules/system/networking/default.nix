{...}: {
  flake.nixosModules.networking = {pkgs, ...}: {
    networking = {
      networkmanager = {
        enable = true;
        # dns = "none";
      };

      firewall.enable = false;
    };

    systemd.services.NetworkManager-wait-online.enable = false;

    environment.systemPackages = with pkgs; [
      unstable.proton-vpn
    ];
  };
}
