{
  lib,
  stdenv,
  fetchurl,
  undmg,
}:
stdenv.mkDerivation rec {
  pname = "fladder";
  version = "0.8.1";

  src = fetchurl {
    url = "https://github.com/DonutWare/Fladder/releases/download/v${version}/Fladder-macOS-${version}.dmg";
    sha256 = "sha256-Iax5l1jwvbzNvxhL+xGCuz5SET7CKDmsA3PAAREY1VE=";
  };

  nativeBuildInputs = [ undmg ];

  unpackPhase = ''
    undmg $src
  '';

  installPhase = ''
    mkdir -p $out/Applications
    cp -r Fladder.app $out/Applications/
  '';

  meta = with lib; {
    description = "Fladder - A Simple Jellyfin frontend built on top of Flutter.";
    homepage = "https://github.com/DonutWare/Fladder";
    license = licenses.gpl3;
    platforms = platforms.darwin;
  };
}
