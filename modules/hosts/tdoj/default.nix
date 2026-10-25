{
  inputs,
  self,
  ...
}: {
  flake.nixosConfigurations.host = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      system
      user
      networking
      bootloader
    ];

    imports = [
      /etc/nixos/hardware-configuration.nix
    ];
  };
}
