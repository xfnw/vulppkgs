{ writeTextFile
, fetchurl
}:

let
  extid = "ddkjiahejlhfcafbddmgiahcphecmpfh";
  crx = fetchurl {
    # returned from:
    # https://clients2.google.com/service/update2/crx?acceptformat=crx2,crx3&prodversion=${chromiumMajorVersion}.0&x=id%3Dddkjiahejlhfcafbddmgiahcphecmpfh%26installsource%3Dondemand%26uc
    url = "https://clients2.googleusercontent.com/crx/blobs/AVFY1MNzBUmg12i5Dc0gHXaeUabUHCacFyljmvfEbWWgdQHpDfpCi-F8f0Kk_TFScgtWAe-C0NANkTg9gGyzQB40yUwK8DMmPfF-ge6iBM18pTIVNteeGnLyZ-QGk_os3mNmAMZSmuVv7mays9pu8zS_1RO-BvVqX2kRRw/DDKJIAHEJLHFCAFBDDMGIAHCPHECMPFH_2026_1223_54_0.crx";
    hash = "sha256-8/nnN9nbf54QOsAQ069g4qv7LZ6OwEkXcH1JzDT7w8w=";
  };
in
writeTextFile {
  name = "ubo-lite";
  text = builtins.toJSON {
    external_crx = crx;
    external_version = "2026.1223.54";
  };
  destination = "/share/chromium/extensions/${extid}.json";
}
