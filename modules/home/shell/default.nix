# Shell-модули пользователя: fish, direnv.
{ ... }:

{
  imports = [
    ./direnv.nix
    ./fish.nix
  ];
}
