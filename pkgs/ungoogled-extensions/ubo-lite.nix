{ writeTextFile
, fetchurl
}:

let
  extid = "ddkjiahejlhfcafbddmgiahcphecmpfh";
  crx = fetchurl {
    # returned from:
    # https://clients2.google.com/service/update2/crx?acceptformat=crx2,crx3&prodversion=${chromiumMajorVersion}.0&x=id%3Dddkjiahejlhfcafbddmgiahcphecmpfh%26installsource%3Dondemand%26uc
    url = "https://clients2.googleusercontent.com/crx/blobs/AVFY1MNSDVPpGAZxuZZGLI5uIDMD2IhwxCY7__D09BGpctvJo-6kmgsXbcqA3lT_KbAcwTNki9tcDUDPNopcl_t-02ZS7yZwYQzIpqAcoQbKieiqnmLr3SteIq6QmM2NmxdNAMZSmuWtvIGIDmyvLW396dXn7ZAdbHY2aw/DDKJIAHEJLHFCAFBDDMGIAHCPHECMPFH_2026_1214_1444_0.crx";
    hash = "sha256-6UR/b7pEtuqKjVrf+QLPNKVitqclZnDamKAbtp6OjCc=";
  };
in
writeTextFile {
  name = "ubo-lite";
  text = builtins.toJSON {
    external_crx = crx;
    external_version = "2026.1214.1444";
  };
  destination = "/share/chromium/extensions/${extid}.json";
}
