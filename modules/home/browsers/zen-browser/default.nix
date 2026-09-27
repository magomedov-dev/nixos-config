# Zen browser: the unwrapped package from the `zen-browser` flake input,
# wrapped here with declarative policies, locked prefs and extension
# enforcement (same approach as the upstream repo).
#
# Requires:
#  - the `zen-browser` flake input, reachable here as `inputs.zen-browser`
#    (home-manager.extraSpecialArgs passes `inputs`, see flake.nix);
#  - no NUR: extensions are enforced via policies.ExtensionSettings.
{
  inputs,
  pkgs,
  lib,
  ...
}:

let
  prefs = import ./prefs.nix;
  extensions = import ./extensions.nix { };
  policies = import ./policies.nix;
in
{
  home.packages = [
    (pkgs.wrapFirefox
      inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.zen-browser-unwrapped
      {
        # lockPref — не «значение по умолчанию», а жёсткая фиксация: профиль
        # читает их при каждом старте, изменить их в about:config или в
        # настройках Zen нельзя, только правкой prefs.nix + пересборкой.
        # Для настроек, которые должны оставаться лишь дефолтом, нужен
        # defaultPref() — см. описание в knowledge.md.
        extraPrefs = lib.concatLines (
          lib.mapAttrsToList (
            name: value: "lockPref(${lib.strings.toJSON name}, ${lib.strings.toJSON value});"
          ) prefs
        );

        extraPolicies = policies // {
          ExtensionSettings = builtins.listToAttrs extensions;
        };
      }
    )
  ];
}
