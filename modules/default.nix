{
  inputs,
  self,
  ...
}: {
  flake.nixosConfigurations.host = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      system
      user
    ];

    imports = [
      /etc/nixos/hardware-configuration.nix
    ];
  };
}
