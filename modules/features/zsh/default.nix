{inputs, ...}: {
  perSystem = {
    pkgs,
    lib,
    ...
  }: {
    packages.zsh = inputs.wrappers.wrappers.zsh.wrap {
      inherit pkgs;

      zshAliases = {
        vi = lib.getExe pkgs.vim;
        cat = lib.getExe pkgs.bat;
      };
    };
  };
}
