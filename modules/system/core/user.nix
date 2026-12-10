{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.user = {
    pkgs,
    lib,
    ...
  }: {
    users.users.tdoj = {
      isNormalUser = true;
      initialPassword = "Password";

      shell = pkgs.zsh;

      extraGroups = [
        "root"
        "wheel"
      ];

      openssh.authorizedKeys.keys = [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIEt+Yo2gnLKqtsAbNYxdRV5rf2FI6fUumuT0JGu7heEM"
        "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABgQDD41TVDFoD1L/eO1JPzSBrLES/F1M9AZ9b3HcapWFUu5RdeM533X7T7CDGKBpq8xiAPoWRwmBO+GGcFEkKsXDVBgRHL6XbpxlLHCdJ6aRWnnLgMrF11D5/zUCYX5W1fDfXoK4xlt/IGm2Dn2JRJKnEf7+sHTEch+LJ541+TL8u3EKoEODy0ih/XBykLf98ssbQj0f4L1N9xsMp2rUoEbWCQHfSUJMq8sN5MybTi3R6PBo+CN6HQoH0hQWkMkn3o74PSj7IslK+iXLptYEAUrkC+ZNpiRplQ5EPh5xkuJYRb6uQMDMjf8ASVxKY9M4tilMwUqqsodDsBg5k+DUXeSBa61Vh+BcUG+UnGtB+MRJ4ROLPzNDJ8Fj37S8FBe/bU89NDid9jRzmvTxGXNrHmypQKCItV30oFmox00gNG/1MN2i12yYemc/ywJqM7dj0wqoqiGJ7VajwgXcDBR12hQ85ZVSn+c+5+vWHqx5Iw7GX07f/UD0hCenJCKbyo5dmW38="
      ];
    };
  };
}
