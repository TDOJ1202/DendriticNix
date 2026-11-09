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
      osu-lazer-bin
    ];
  };
}
