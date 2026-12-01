{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.wooting = {
    pkgs,
    lib,
    ...
  }: {
    hardware.wooting.enable = true;

    environment.systemPackages = with pkgs; [
      wooting-udev-rules
      wootility
    ];
  };
}
