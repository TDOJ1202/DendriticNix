{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.KDE = {
    pkgs,
    lib,
    ...
  }: {
    # Enable the KDE Plasma Desktop Environment.
    services.desktopManager.plasma6.enable = true;

    environment.systemPackages = with pkgs; [
      kdePackages.kate
      kdePackages.kwallet
      kdePackages.kwallet-pam
      kdePackages.kwalletmanager
      obsidian
      btop
    ];

    programs.firefox.enable = true;
  };
}
