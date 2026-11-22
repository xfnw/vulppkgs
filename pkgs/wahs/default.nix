{ fetchFromGitHub
, rustPlatform
, pkgconf
, zstd
}:

rustPlatform.buildRustPackage {
  pname = "wahs";
  version = "0-unstable-2026-11-22";

  src = fetchFromGitHub {
    owner = "xfnw";
    repo = "wahs";
    rev = "e53617ee2c9bea53adf608b38acf5d4779a5a632";
    hash = "sha256-7IBP5xh0uvM9s5R6qu6bQVSvXoBzgnqOV8JgB8JVRZw=";
  };

  cargoHash = "sha256-1922PykMz8Ft+czNi4kciApb/w1qO2gre4rliUZav3A=";

  nativeBuildInputs = [ pkgconf ];
  buildInputs = [ zstd ];
}
