{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.prism = {
    pkgs,
    lib,
    ...
  }: {
    environment.systemPackages = with pkgs; [
      prismlauncher
    ];
  };
}
