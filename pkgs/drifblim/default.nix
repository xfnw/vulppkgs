{ pkgsBuildBuild
, stdenvNoCC
, fetchFromSourcehut
, lib
, makeWrapper
, uxncli
}:

let
  uxnasm-archive = pkgsBuildBuild.stdenv.mkDerivation {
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

    nativeBuildInputs = [ uxnasm-archive ];

    buildPhase = ''
      uxnasm src/drifblim.tal drifblim.rom
    '';

    installPhase = ''
      cp drifblim.rom $out
    '';
  };
in stdenvNoCC.mkDerivation {
  pname = "drifblim";
  version = "54K-unstable-2026-12-23";

  src = fetchFromSourcehut {
    owner = "~rabbits";
    repo = "drifblim";
    rev = "317e7e00b291644b5f3d8042396427cd0c545d66";
    hash = "sha256-IVBZdVfKcu3HkLab8I7MNnHp4z2xRaAzYbMSpGSKZL8=";
  };

  nativeBuildInputs = [ makeWrapper uxncli ];

  buildPhase = ''
    uxncli ${drifblim-bootstrap} src/drifblim.tal drifblim.rom
  '';

  installPhase = ''
    install -Dm 444 -t $out/bin drifblim.rom
    makeWrapper ${lib.getExe uxncli} $out/bin/drifblim --add-flag $out/bin/drifblim.rom
  '';

  meta.mainProgram = "drifblim";
}
