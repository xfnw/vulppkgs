{ stdenv
, fetchFromSourcehut
}:

stdenv.mkDerivation {
  pname = "uxncli";
  version = "79K-unstable-2026-11-17";

  src = fetchFromSourcehut {
    owner = "~rabbits";
    repo = "uxncli";
    rev = "4efa8911994997913ada0a627777faaa52f52a9b";
    hash = "sha256-EtuSdANSEBWYO+Wl7km1B5I8h6zstU2mywmQfIrqfzc=";
  };

  buildPhase = ''
    $CC -o uxncli src/uxncli.c
  '';

  installPhase = ''
    install -Dt $out/bin uxncli
  '';
}
