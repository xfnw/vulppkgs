{ fetchFromGitHub
, rustPlatform
}:

rustPlatform.buildRustPackage {
  pname = "metrics-relay";
  version = "0-unstable-2026-12-08";

  src = fetchFromGitHub {
    owner = "xfnw";
    repo = "workspace";
    rev = "d8706b7d4b53db73e04edb6eb8504462247ee0f8";
    hash = "sha256-QWHZ1xmOMJeV+QPrBe5jfGM66PkqzjKjJa3kfpr+dlg=";
  };

  cargoHash = "sha256-BqjEx7Oujfex3TzdX04KBfsmqmrKaCVM6gJK5ZJb1qQ=";

  buildAndTestSubdir = "crates/metrics-relay";
}
