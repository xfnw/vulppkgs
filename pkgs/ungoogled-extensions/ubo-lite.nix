{ writeTextFile
, fetchurl
}:

let
  extid = "ddkjiahejlhfcafbddmgiahcphecmpfh";
  crx = fetchurl {
    # returned from:
    # https://clients2.google.com/service/update2/crx?acceptformat=crx2,crx3&prodversion=${chromiumMajorVersion}.0&x=id%3Dddkjiahejlhfcafbddmgiahcphecmpfh%26installsource%3Dondemand%26uc
    url = "https://clients2.googleusercontent.com/crx/blobs/ARGaeZK8XsPGDFyrABNIic4il6jAp4b96605TEAJpfG6rZQehglLqIvDQnvRmKHHp-SYoLnm5ZRtegzWokQIS3nBi7q8N-MSDQ73P_6KupWJsUBKlOjhEpk9d0Xol-S8nAFwAMZSmuUW9p0D8dnhYn7i7izJQzC3pjCGug/DDKJIAHEJLHFCAFBDDMGIAHCPHECMPFH_2026_1124_1811_0.crx";
    hash = "sha256-WmWS/jPVnR/6LvLlK6W0D9xzafGy33O+Ga76qhrgFQg=";
  };
in
writeTextFile {
  name = "ubo-lite";
  text = builtins.toJSON {
    external_crx = crx;
    external_version = "2026.1124.1811";
  };
  destination = "/share/chromium/extensions/${extid}.json";
}
