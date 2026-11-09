{...}: {
  flake.nixosModules.networking = {...}: {
    networking = {
      networkmanager = {
        enable = true;
        # dns = "none";
      };

      nameservers = [
        "192.168.40.6"
        "9.9.9.9"
      ];

      firewall.enable = false;
    };

    systemd.services.NetworkManager-wait-online.enable = false;
  };
}
