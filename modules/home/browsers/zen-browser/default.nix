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
  extensions = import ./extensions.nix { inherit lib; };
  policies = import ./policies.nix;
in
{
  home.packages = [
    (pkgs.wrapFirefox
      inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.zen-browser-unwrapped
      {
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
