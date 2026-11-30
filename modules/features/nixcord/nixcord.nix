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
    imports = [inputs.nixcord.nixosModules.nixcord];

    programs.nixcord = {
      enable = true;
      user = "tdoj";

      discord.enable = false;
      vesktop.enable = true;

      config = {
        plugins = {
          crashHandler.enable = true;
          volumeBooster.enable = true;
          gameActivityToggle.enable = true;
          readAllNotificationsButton.enable = true;
          webScreenShareFixes.enable = true;

          webKeybinds = {
            enable = true;
            overrideCommonKeybinds = true;
            showNavigationButtons = true;
          };
        };

        themes.myTheme = ./Theme.css;

        enabledThemes = ["myTheme.css"];
      };
    };
  };
}
