{ writeTextFile
, fetchurl
}:

let
  extid = "ddkjiahejlhfcafbddmgiahcphecmpfh";
  crx = fetchurl {
    # returned from:
    # https://clients2.google.com/service/update2/crx?acceptformat=crx2,crx3&prodversion=${chromiumMajorVersion}.0&x=id%3Dddkjiahejlhfcafbddmgiahcphecmpfh%26installsource%3Dondemand%26uc
    url = "https://clients2.googleusercontent.com/crx/blobs/ARGaeZIUS1tVU8Q0svfFFlJnAjgJc7aIBwsxWyXnP3vc9hNHiOlkPU_T_6zbR85gK23mzs3QuhZidUPlMFcX2LgPt6zoeSst9b6LgogO2fl54Zqqe4hDcB_jh9JKFaSHRizWAMZSmuWA569PtU-azta_1cWIfO6hfdQQQg/DDKJIAHEJLHFCAFBDDMGIAHCPHECMPFH_2026_1204_2038_0.crx";
    hash = "sha256-Q/i/59hP+BVroL4XuU2Z2UsPdvRHfKFNCHEgb597fR8=";
  };
in
writeTextFile {
  name = "ubo-lite";
  text = builtins.toJSON {
    external_crx = crx;
    external_version = "2026.1204.2038";
  };
  destination = "/share/chromium/extensions/${extid}.json";
}
