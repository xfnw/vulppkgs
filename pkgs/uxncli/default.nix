{ stdenv
, fetchFromSourcehut
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "uxncli";
  version = "78K";

  src = fetchFromSourcehut {
    owner = "~rabbits";
    repo = "uxncli";
    tag = finalAttrs.version;
    hash = "sha256-8O/jlvrexwIc6voDvgSdK+74lWSuvpCl1BLQIEjS+SE=";
  };

  buildPhase = ''
    $CC -o uxncli src/uxncli.c
  '';

  installPhase = ''
    install -Dt $out/bin uxncli
  '';

  meta.mainProgram = "uxncli";
})
