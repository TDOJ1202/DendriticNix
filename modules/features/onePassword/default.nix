{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.onePassword = {
    pkgs,
    lib,
    ...
  }: {
    # Password manager
    programs._1password-gui = {
      enable = true;
      polkitPolicyOwners = ["tdoj"];
    };

    programs._1password.enable = true; # enables CLI version

    services.fprintd.enable = true;

    security.polkit.enable = true;

    security.pam.services.login = {
      fprintAuth = true;
      kwallet.enable = true;
    };
  };
}
