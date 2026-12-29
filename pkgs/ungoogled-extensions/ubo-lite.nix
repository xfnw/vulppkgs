{ writeTextFile
, fetchurl
}:

let
  extid = "ddkjiahejlhfcafbddmgiahcphecmpfh";
  crx = fetchurl {
    # returned from:
    # https://clients2.google.com/service/update2/crx?acceptformat=crx2,crx3&prodversion=${chromiumMajorVersion}.0&x=id%3Dddkjiahejlhfcafbddmgiahcphecmpfh%26installsource%3Dondemand%26uc
    url = "https://clients2.googleusercontent.com/crx/blobs/AVFY1MM-5L-V_LC3V-Gyk_wYj0jk_QbGPV-t-VuF002yq7CPBtLD4BHso63axkcBdsRM4m1v4FhVtipf_alil1m2E_Z2N-dmbj9zrtx14DV-YCTeZhUX4-05CpEE-Y-Ba-ajAMZSmuUOYlvyPU4TLRNUx8XXUGakwC3aPA/DDKJIAHEJLHFCAFBDDMGIAHCPHECMPFH_2026_1228_1533_0.crx";
    hash = "sha256-IN++XtcSxB0IlKVZtn/QO9Ga+wBBAPL1lsXS56N7LuA=";
  };
in
writeTextFile {
  name = "ubo-lite";
  text = builtins.toJSON {
    external_crx = crx;
    external_version = "2026.1228.1533";
  };
  destination = "/share/chromium/extensions/${extid}.json";
}
