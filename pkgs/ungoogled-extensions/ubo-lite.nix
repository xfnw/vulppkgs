{ writeTextFile
, fetchurl
}:

let
  extid = "ddkjiahejlhfcafbddmgiahcphecmpfh";
  crx = fetchurl {
    # returned from:
    # https://clients2.google.com/service/update2/crx?acceptformat=crx2,crx3&prodversion=${chromiumMajorVersion}.0&x=id%3Dddkjiahejlhfcafbddmgiahcphecmpfh%26installsource%3Dondemand%26uc
    url = "https://clients2.googleusercontent.com/crx/blobs/ARGaeZKy0MntTWoaSWHJ1Cd-bdOoe9PTiX2WvKI9mHoDkkaEKW322NFluaSffMgr7CnoxiQYLaBnZm6ZSw4o0sFAqVHxsWv90GqTKgH_4OG4sLyI6PvKFWYIbfL2ArssxzSkAMZSmuVrDjhp5ughxOV3WagTbv5-GW3oAg/DDKJIAHEJLHFCAFBDDMGIAHCPHECMPFH_2026_1122_1948_0.crx";
    hash = "sha256-7XNM9qMFYXQ9SoMaAfza1NeIo2msEFNVA4P8hQAoomU=";
  };
in
writeTextFile {
  name = "ubo-lite";
  text = builtins.toJSON {
    external_crx = crx;
    external_version = "2026.1122.1948";
  };
  destination = "/share/chromium/extensions/${extid}.json";
}
