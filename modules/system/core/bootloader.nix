{...}: {
  flake.nixosModules.bootloader = {pkgs, ...}: {
    boot = {
      loader = {
        # Set bootloader timeout
        timeout = 5;

        efi = {
          # Enable efi var mutation
          canTouchEfiVariables = true;
        };

        # Enable grub
        grub = {
          efiSupport = true;

          # Fix resolution issues
          device = "nodev";
          theme = pkgs.catppuccin-grub;
        };
      };

      plymouth = {
        enable = true;

        theme = "catppuccin-mocha";
        themePackages = with pkgs; [
          # By default we would install all themes
          (catppuccin-plymouth.override {
            variant = "mocha";
          })
        ];
      };

      # Disable PCIe ASPM due to networking issues
      kernelParams = [
        "pcie_aspm.policy=performance"
        "pcie_port_pm=off"
      ];

      # Set kernel to latest available version
      kernelPackages = pkgs.linuxPackages_latest;
    };
  };
}
