{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.vesktop = {
    pkgs,
    lib,
    ...
  }: {
    programs.vesktop = {
      enable = true;

      vencord.settings = {
        autoUpdate = false;
        autoUpdateNotification = false;
        notifyAboutUpdates = false;
        useQuickCss = true;
        disableMinSize = true;

        plugins = {
          ReadAllNotificationsButton.enabled = true;
          FakeNitro.enabled = true;
          VolumeBooster.enabled = true;
          GameActivityToggle.enabled = true;
        };
      };
    };
  };
}
