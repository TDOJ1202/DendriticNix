{
  description = "Dedritic nix";

  inputs = {
    # Main nixpkgs
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixpkgs-unstable";

    # Nixparts and vital import tree
    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url = "github:vic/import-tree";

    # Nix Wrapper Modules
    wrappers.url = "github:nix-community/nix-wrapper-modules";

    nvim.url = "git+https://git.voidarc.co.uk/voidarc/nvim";

    # flatpak
    nix-flatpak.url = "github:gmodena/nix-flatpak/";

    # Discord
    nixcord.url = "github:4evy/nixcord";
  };

  outputs = inputs:
    inputs.flake-parts.lib.mkFlake {
      inherit inputs;
    } (inputs.import-tree ./modules);
}
