{ lib }:

let
  extension =
    shortId: guid:
    {
      pinned ? false,
    }:
    {
      name = guid;
      value = {
        install_url = "https://addons.mozilla.org/en-US/firefox/downloads/latest/${shortId}/latest.xpi";
        installation_mode = "normal_installed";
      }
      // lib.optionalAttrs pinned { default_area = "navbar"; };
    };
in
[
  (extension "ublock-origin" "uBlock0@raymondhill.net" { })
  (extension "istilldontcareaboutcookies" "idcac-pub@guus.ninja" { })
  (extension "privacy-badger17" "jid1-MnnxcxisBPnSXQ@jetpack" { })
  (extension "decentraleyes" "jid1-BoFifL9Vbdl2zQ@jetpack" { })
  (extension "bitwarden-password-manager" "{446900e4-71c2-419f-a6a7-df9c091e268b}" { pinned = true; })
  (extension "darkreader" "addon@darkreader.org" { })
  (extension "simple-translate" "simple-translate@sienori" { })
  (extension "tampermonkey" "firefox@tampermonkey.net" { })
]
