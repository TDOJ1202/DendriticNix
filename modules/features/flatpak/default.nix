{inputs, ...}: {
  flake.nixosModules.flatpak = {...}: {
    imports = [inputs.nix-flatpak.nixosModules.nix-flatpak];

    services.flatpak = {
      enable = true;

      packages = [
        "org.vinegarhq.Sober"
        "com.overwolf.curseforge"
      ];

      # Optional, but recommended for Sober since it updates often:
      update.auto.enable = true;
      # update.auto.onCalendar = "weekly";
    };
  };
}
