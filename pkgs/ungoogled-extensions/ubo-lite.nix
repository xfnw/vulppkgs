{ writeTextFile
, fetchurl
}:

let
  extid = "ddkjiahejlhfcafbddmgiahcphecmpfh";
  crx = fetchurl {
    # returned from:
    # https://clients2.google.com/service/update2/crx?acceptformat=crx2,crx3&prodversion=${chromiumMajorVersion}.0&x=id%3Dddkjiahejlhfcafbddmgiahcphecmpfh%26installsource%3Dondemand%26uc
    url = "https://clients2.googleusercontent.com/crx/blobs/AVFY1MNHIWTxU0nehdrrBgvWmrSgSEI8HZgwwpk2ynqsU3ibLGUH2gYIOvHnM5IJpLl9PxSeKIEdd-CJJpzdri7ivKXLLHASMIILqqXFYIMPz-hzh17-N5qL-K_rOzosiXQoAMZSmuVhXY9pmCG5A67wTXIdtfrcvwzTVg/DDKJIAHEJLHFCAFBDDMGIAHCPHECMPFH_2026_1218_1630_0.crx";
    hash = "sha256-RDxuNu4dRmALCyGDJ5P/ZReyl+zczd2VZuAUfIISNWk=";
  };
in
writeTextFile {
  name = "ubo-lite";
  text = builtins.toJSON {
    external_crx = crx;
    external_version = "2026.1218.1630";
  };
  destination = "/share/chromium/extensions/${extid}.json";
}
