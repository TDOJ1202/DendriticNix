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
      # Local copy of the nixpkgs package, bumped to 2026.1115.0 until
      # nixpkgs 26.05/unstable catches up.
      (pkgs.callPackage ../../../pkgs/osu-lazer-bin.nix {})
    ];
  };
}
