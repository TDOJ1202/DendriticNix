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
    services.xserver.enable = true;

    # Enable the KDE Plasma Desktop Environment.
    services.displayManager.sddm.enable = true;
    services.desktopManager.plasma6.enable = true;

    environment.systemPackages = with pkgs; [
      kdePackages.kate
      kdePackages.kwallet
      kdePackages.kwallet-pam
      kdePackages.kwalletmanager
      kdePackages.dragon
      obsidian
      btop
      alacritty
      vesktop

      # File manager
      nemo
      smbclient-ng
      gvfs
    ];

    programs.firefox.enable = true;
  };
}
