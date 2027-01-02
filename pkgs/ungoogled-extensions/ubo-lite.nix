{ writeTextFile
, fetchurl
}:

let
  extid = "ddkjiahejlhfcafbddmgiahcphecmpfh";
  crx = fetchurl {
    # returned from:
    # https://clients2.google.com/service/update2/crx?acceptformat=crx2,crx3&prodversion=${chromiumMajorVersion}.0&x=id%3Dddkjiahejlhfcafbddmgiahcphecmpfh%26installsource%3Dondemand%26uc
    url = "https://clients2.googleusercontent.com/crx/blobs/AVFY1MNAUYYZhxV9dcIxcWUCB-S4hhczRKS2LPYqh2aDkWFB2j_pJrBWEthldGA3362ctsKhuUF3ehYY7SAIWIUVDMs8pFOHWXs-T8GXthu9xgtMrrEZy4HZsO4aM5UZ8kwBAMZSmuVqtWi4Bqz69AR5DhgAIYZSuT_8WA/DDKJIAHEJLHFCAFBDDMGIAHCPHECMPFH_2027_101_1756_0.crx";
    hash = "sha256-u/xwtQDWb0RaDqfrUXwHfQm0Jj18sNbRDhxTVMJGVSA=";
  };
in
writeTextFile {
  name = "ubo-lite";
  text = builtins.toJSON {
    external_crx = crx;
    external_version = "2027.101.1756";
  };
  destination = "/share/chromium/extensions/${extid}.json";
}
