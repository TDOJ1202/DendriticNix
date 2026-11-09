{
  inputs,
  self,
  ...
}: {
  flake.nixosConfigurations.host = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      hostConfiguration
      zsh
      git
      amdDrivers
      desktop
      gaming
      vesktop
      development
      bottles
    ];
  };
}
