{ writeTextFile
, fetchurl
}:

let
  extid = "ddkjiahejlhfcafbddmgiahcphecmpfh";
  crx = fetchurl {
    # returned from:
    # https://clients2.google.com/service/update2/crx?acceptformat=crx2,crx3&prodversion=${chromiumMajorVersion}.0&x=id%3Dddkjiahejlhfcafbddmgiahcphecmpfh%26installsource%3Dondemand%26uc
    url = "https://clients2.googleusercontent.com/crx/blobs/ARGaeZKhTjsZiT_bv4QctoiIXDfCJwgWmBGzzpOT5pflV75GNzPf_U6095-BVEu2AINrJmfGRhgdsQREsZJQ08Xje7jSdG1R6MOSLcgDGVOWj1kHJSxvQ8KVe2-1GwGR4f3IAMZSmuWvv7cGA-T1WQUORHh5K7YBZbk5TQ/DDKJIAHEJLHFCAFBDDMGIAHCPHECMPFH_2026_1127_1828_0.crx";
    hash = "sha256-Mve9eESxhDKRc4Wqn7Y5iH7z8KjJwJTkFdizTHhks/E=";
  };
in
writeTextFile {
  name = "ubo-lite";
  text = builtins.toJSON {
    external_crx = crx;
    external_version = "2026.1127.1828";
  };
  destination = "/share/chromium/extensions/${extid}.json";
}
