{
  lib,
  appimageTools,
  fetchurl,
}:

let
  pname = "arara-voice";
  version = "0.7.0";

  src = fetchurl {
    url = "https://github.com/davimatosms/Arara-voice/releases/download/v${version}/Arara-${version}-x86_64.AppImage";
    hash = "sha256-s5CfqNWPBFKMig1kvLp3Sfl5f5KEQXfXMXjptC2YM+w=";
  };

  contents = appimageTools.extract { inherit pname version src; };
in
appimageTools.wrapType2 {
  inherit pname version src;

  # The AppImage carries its own Java runtime, which loads these through JNativeHook
  # (the global shortcut) and AWT
  extraPkgs =
    pkgs: with pkgs; [
      alsa-lib
      libx11
      libxext
      libxi
      libxrender
      libxtst
      libxkbcommon
      xkeyboard-config
      fontconfig
      freetype
    ];

  extraInstallCommands = ''
    install -Dm444 ${contents}/Arara.desktop $out/share/applications/${pname}.desktop
    substituteInPlace $out/share/applications/${pname}.desktop \
      --replace-fail "Exec=Arara" "Exec=${pname}" \
      --replace-fail "Icon=Arara" "Icon=${pname}"
    install -Dm444 ${contents}/Arara.png $out/share/icons/hicolor/256x256/apps/${pname}.png
  '';

  meta = {
    description = "Free, local voice dictation for Brazilian Portuguese (Whisper), pastes the text at the cursor";
    homepage = "https://github.com/davimatosms/Arara-voice";
    license = lib.licenses.mit;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = [ "x86_64-linux" ];
    mainProgram = pname;
  };
}
