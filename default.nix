{ stdenvNoCC }:
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "rime-dict";
  version = "20201230";
  dontUnpack = true;
  src = ./rime-dict;
  installPhase = ''
    runHook preInstall

    mkdir -p $out/share/rime-data
    cp -r $src/* $out/share/rime-data/

    runHook postInstall
  '';
})
