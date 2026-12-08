{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.osu = {
    pkgs,
    lib,
    ...
  }: {
    environment.systemPackages = with pkgs; [
      # Local copy of the nixpkgs package
      # (pkgs.callPackage ../../../pkgs/osu-lazer-bin.nix {})

      unstable.osu-lazer-bin
    ];
  };
}
