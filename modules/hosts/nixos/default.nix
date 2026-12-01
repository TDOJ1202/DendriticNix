{
  inputs,
  self,
  ...
}: {
  flake.nixosConfigurations.nixos = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      hostConfiguration
      zsh
      amdDrivers
      desktop
      gaming
      development
      bottles
      obs-studio
      gparted
      flatpak
      wooting
    ];
  };
}
