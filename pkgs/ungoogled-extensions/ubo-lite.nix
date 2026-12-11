{ writeTextFile
, fetchurl
}:

let
  extid = "ddkjiahejlhfcafbddmgiahcphecmpfh";
  crx = fetchurl {
    # returned from:
    # https://clients2.google.com/service/update2/crx?acceptformat=crx2,crx3&prodversion=${chromiumMajorVersion}.0&x=id%3Dddkjiahejlhfcafbddmgiahcphecmpfh%26installsource%3Dondemand%26uc
    url = "https://clients2.googleusercontent.com/crx/blobs/AVFY1MOCfJ-yNcpCLR3oBy2HG28XzY6L66lnmJFzZyR5qt5ENuF6h7dcLmZ5wh_ivu62q7rq9gRLoSkgR6ui1tiMwVC_8KPE9IvHEiBSSTONLSVqwEP2EgMHfjvSuVUW9QekAMZSmuValSWsAE_p7XY6sw921Iuue4PYJw/DDKJIAHEJLHFCAFBDDMGIAHCPHECMPFH_2026_1210_1510_0.crx";
    hash = "sha256-1HW+CZCxlpzFRS0mIf4SYb1NS99KssuHuDr7X2Kp7Lg=";
  };
in
writeTextFile {
  name = "ubo-lite";
  text = builtins.toJSON {
    external_crx = crx;
    external_version = "2026.1210.1510";
  };
  destination = "/share/chromium/extensions/${extid}.json";
}
