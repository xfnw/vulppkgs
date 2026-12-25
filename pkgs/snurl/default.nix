{ stdenv
, fetchFromCodeberg
, zig
, pkgconf
, openssl
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "snurl";
  version = "0-unstable-2026-11-22";

  src = fetchFromCodeberg {
    owner = "liberty";
    repo = "snurl";
    rev = "3f9e9b73b8b9ad878fe34f4eaf2ff733a6379547";
    hash = "sha256-2Mfmz5GJaGKcJlW/KxvQ2OFcGBfkVzVY//h4tTJ2JLQ=";
  };

  nativeBuildInputs = [ zig pkgconf ];
  buildInputs = [ openssl ];
  strictDeps = true;

  zigDeps = zig.fetchDeps {
    inherit (finalAttrs) pname version src;
    hash = "sha256-DrXQnKH+HVq/+H3sD6srQu3lBkSz5k3AoiFInIxUNw4=";
  };

  postConfigure = ''
    ln -s ${finalAttrs.zigDeps} "$ZIG_GLOBAL_CACHE_DIR/p"
  '';
})
