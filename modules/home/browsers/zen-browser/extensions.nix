# Расширения Zen, устанавливаемые политикой (policies.json → ExtensionSettings)
# вместо ручной установки из AMO. Вызывается из zen-browser/default.nix как
# `import ./extensions.nix { }` — потому файл ФУНКЦИЯ (заголовок `{ ... }:`).
#
# Список: uBlock Origin, I still don't care about cookies, Privacy Badger,
# Decentraleyes, Bitwarden (закреплён), Dark Reader, Simple Translate.
#
# Что делает каждый элемент (через helper `extension` ниже):
#   install_url         — XPI последней версии с AMO;
#   installation_mode   — normal_installed: ставится автоматически, но может
#                         быть отключён пользователем в браузере;
#   default_area        — где кнопка: navbar (панель) / menupanel (пазл).
#
# pinned решает ровно одно: где живёт кнопка расширения.
#   pinned = true  → default_area = "navbar"    — кнопка на панели, то есть
#                    расширение «закреплено»;
#   pinned = false → default_area = "menupanel" — кнопка уезжает в панель
#                    расширений (значок с пазлом), на панели её нет.
# Это официальные значения политики (modules/policies/policies-schema.json:
# navbar = «Place the extension's button on the toolbar»,
# menupanel = «Place the extension's button in the extensions panel»).
#
# поэтому закреплён ровно один Bitwarden: остальные ставятся и работают, но
# их кнопок на панели нет.
{ ... }:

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
        default_area = if pinned then "navbar" else "menupanel";
      };
    };
in
[
  (extension "ublock-origin" "uBlock0@raymondhill.net" { pinned = false; })
  (extension "istilldontcareaboutcookies" "idcac-pub@guus.ninja" { pinned = false; })
  (extension "privacy-badger17" "jid1-MnnxcxisBPnSXQ@jetpack" { pinned = false; })
  (extension "decentraleyes" "jid1-BoFifL9Vbdl2zQ@jetpack" { pinned = false; })
  (extension "bitwarden-password-manager" "{446900e4-71c2-419f-a6a7-df9c091e268b}" { pinned = true; })
  (extension "darkreader" "addon@darkreader.org" { pinned = false; })
  (extension "simple-translate" "simple-translate@sienori" { pinned = false; })
]
