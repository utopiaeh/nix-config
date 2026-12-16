(final: prev: {
  rex-terminal = final.stdenvNoCC.mkDerivation rec {
    pname = "rex-terminal";
    version = "1.0.1-2429";

    src = final.fetchurl {
      url = "https://dl.superlogical.com/public/rex-app/stable/Rex-${version}.dmg";
      hash = "sha256-5WWGNllGURn83C4hlQsKJSRF2Il62rI+CQrVJ9HIDKM=";
    };

    nativeBuildInputs = [ final._7zz ];
    sourceRoot = "Rex";
    unpackPhase = "7zz x -snld $src";
    dontFixup = true;

    installPhase = ''
      mkdir -p $out/Applications $out/bin
      cp -R Rex.app $out/Applications/
      ln -s "$out/Applications/Rex.app/Contents/Helpers/Rex Server.rex/Contents/MacOS/rex" $out/bin/rex
    '';

    meta = {
      description = "Terminal and multiplexer by Superlogical, built on libghostty";
      homepage = "https://www.superlogical.com/rex";
      platforms = final.lib.platforms.darwin;
      sourceProvenance = [ final.lib.sourceTypes.binaryNativeCode ];
    };
  };
})
