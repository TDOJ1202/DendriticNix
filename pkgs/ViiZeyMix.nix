# ViiZeyMix 0.8.2 AppImage package.
{
  lib,
  fetchurl,
  appimageTools,
}: let
  pname = "viizeymix";
  version = "0.8.2";

  src = fetchurl {
    url = "https://github.com/PetLucy/ViiZeyMix/releases/download/v${version}/ViiZeyMix-${version}-x86_64.AppImage";
    hash = "sha256-UhRHHPqy5zwTpLDmVZzna9y+5AfFI4UTO0T6dz3+mXA=";
  };

  contents = appimageTools.extract {inherit pname version src;};

  meta = {
    description = "VoiceMeeter-style PipeWire mixer and router";
    homepage = "https://github.com/PetLucy/ViiZeyMix";
    changelog = "https://github.com/PetLucy/ViiZeyMix/releases/tag/v${version}";
    license = lib.licenses.gpl3Plus;
    mainProgram = "viizeymix";
    platforms = ["x86_64-linux"];
    sourceProvenance = with lib.sourceTypes; [binaryNativeCode];
  };
in
appimageTools.wrapType2 {
  inherit pname version src meta;

  # The bundled C helpers link against libpipewire-0.3 from the host.
  extraPkgs = pkgs: [pkgs.pipewire];

  extraInstallCommands = ''
    install -m 444 -D ${contents}/io.github.petlucy.viizeymix.desktop -t $out/share/applications
    install -m 444 -D ${contents}/io.github.petlucy.viizeymix.svg -t $out/share/icons/hicolor/scalable/apps
  '';
}
