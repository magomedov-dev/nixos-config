# direnv + nix-direnv: окружения проектов из .envrc.
#
# nix-direnv кэширует окружение flake/devshell — `nix develop` и `use flake`
# не пересобираются при каждом cd. Нужен fzf из fish.nix для Ctrl+T-навигации.
{ ... }:

{
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  # bash как запасной шелл (пользовательский login-shell — fish,
  # hosts/lucienne/default.nix).
  programs.bash.enable = true;
}
