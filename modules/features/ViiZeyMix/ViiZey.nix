{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.ViiZey = {
    pkgs,
    lib,
    ...
  }: {
    environment.systemPackages = with pkgs; [
      (pkgs.callPackage ../../../pkgs/ViiZeyMix.nix {})
    ];
  };
}
