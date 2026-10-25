{...}: {
  flake.nixosModules.imports = {...}: {
    imports = [
      /etc/nixos/hardware-configuration.nix
    ];
  };
}
