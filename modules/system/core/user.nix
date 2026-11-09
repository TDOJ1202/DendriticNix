{...}: {
  flake.nixosModules.user = {...}: {
    users.users.tdoj = {
      isNormalUser = true;
      initialPassword = "Password";

      extraGroups = [
        "root"
        "wheel"
      ];
    };
  };
}
