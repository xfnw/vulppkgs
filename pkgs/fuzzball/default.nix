{ stdenv
, fetchFromGitHub
, openssl
, pcre2
}:

stdenv.mkDerivation {
  pname = "fuzzball";
  version = "7.2.1-unstable-2026-11-22";

  src = fetchFromGitHub {
    owner = "fuzzball-muck";
    repo = "fuzzball";
    rev = "75c39adc485571bbb221aaa2ccf2b214c38c77b3";
    hash = "sha256-9KCyA6zPpNCujomNoDMJBP9UyBxIEeVcfaNPlv52BDo=";
  };

  buildInputs = [ openssl pcre2 ];

  configurePhase = ''
    ./configure --with-ssl=${openssl.dev} --with-pcre=${pcre2.dev} --prefix=$out
  '';
}
