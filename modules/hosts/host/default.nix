{
  inputs,
  self,
  ...
}: {
  flake.nixosConfigurations.host = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      hostConfiguration
      zsh
      amdDrivers
      desktop
      gaming
      development
      bottles
    ];
  };
}
