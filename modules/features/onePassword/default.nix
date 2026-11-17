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
    systemd.user.services.polkit-gnome-authentication-agent-1 = {
      description = "polkit-gnome-authentication-agent-1";
      wantedBy = ["graphical-session.target"];
      wants = ["graphical-session.target"];
      after = ["graphical-session.target"];
      serviceConfig = {
        Type = "simple";
        ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
        Restart = "on-failure";
        RestartSec = 1;
        TimeoutStopSec = 10;
      };
    };

    security.pam.services.login = {
      fprintAuth = true;
      kwallet.enable = true;
    };
  };
}
