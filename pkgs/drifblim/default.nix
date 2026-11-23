{ stdenv
, stdenvNoCC
, fetchFromSourcehut
, makeWrapper
, uxncli
}:

let
  uxnasm-archive = stdenv.mkDerivation {
    pname = "uxnasm-archive";
    version = "0-unstable-2025-12-28";

    src = fetchFromSourcehut {
      owner = "~rabbits";
      repo = "uxn";
      rev = "64e9f46f790eec0acafa516bcc325a8b39bcfe98";
      hash = "sha256-k38aGkFT3RljOD3/eqC2r+WTjd/3WrPDGn4TMGwMutw=";
    };

    buildPhase = ''
      $CC -o uxnasm archive/uxnasm.c
    '';

    installPhase = ''
      install -Dt $out/bin uxnasm
    '';
  };

  drifblim-bootstrap = stdenvNoCC.mkDerivation {
    pname = "drifblim-bootstrap";
    version = "0-unstable-2026-06-09";

    src = fetchFromSourcehut {
      owner = "~rabbits";
      repo = "drifblim";
      # last commit that uxnasm can assemble
      rev = "3646d76fcb5caa0868164bdd8d7c3941fe8fc541";
      hash = "sha256-jyhLOJIOfYosXjrVv77kvKsDurz5O3vHEo5DGnCqrY0=";
    };

    buildPhase = ''
      ${uxnasm-archive}/bin/uxnasm src/drifblim.tal drifblim.rom
    '';

    installPhase = ''
      cp drifblim.rom $out
    '';
  };
in stdenvNoCC.mkDerivation {
  pname = "drifblim";
  version = "54K-unstable-2026-11-09";

  src = fetchFromSourcehut {
    owner = "~rabbits";
    repo = "drifblim";
    rev = "3bc37f786810cc55817b8091b5f66347c0c9f79d";
    hash = "sha256-EET/EBTgm8dyufNb/zY96SsCYkiP5zTucH2EWQvbmE0=";
  };

  nativeBuildInputs = [ makeWrapper ];

  buildPhase = ''
    ${uxncli}/bin/uxncli ${drifblim-bootstrap} src/drifblim.tal drifblim.rom
  '';

  installPhase = ''
    install -Dm 444 -t $out/bin drifblim.rom
    makeWrapper ${uxncli}/bin/uxncli $out/bin/drifblim --add-flag $out/bin/drifblim.rom
  '';
}
