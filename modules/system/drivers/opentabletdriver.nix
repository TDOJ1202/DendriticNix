{...}: {
  flake.nixosModules.opentabletdriver = {pkgs, ...}: {
		hardware.opentabletdriver = {
			enable = true;

			daemon.enable = true;
		};
  };
}
