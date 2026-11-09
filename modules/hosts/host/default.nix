{
  inputs,
  self,
  ...
}: {
  flake.nixosConfigurations.host = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      hostConfiguration
      core
      zsh
      git
      networking
      amdDrivers
    ];
  };
}
