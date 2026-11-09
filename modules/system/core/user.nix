{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.user = {
    pkgs,
    lib,
    ...
  }: let
    modules = with self.nixosModules; [
      zsh
    ];
  in {
    users.users.tdoj = {
      isNormalUser = true;
      initialPassword = "Password";

      shell = pkgs.zsh;

      extraGroups = [
        "root"
        "wheel"
      ];
    };
  };
}
