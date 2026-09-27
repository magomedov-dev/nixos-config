# Git + GitHub CLI.
#
# Exact copy of upstream modules/home-manager/git.nix: no user identity here —
# it is set per-host in the user config (users/magomedov/default.nix).
{ ... }:

{
  programs.git = {
    enable = true;
    settings = {
      init.defaultBranch = "main";
      pull.rebase = true;
      rerere.enabled = true;
      core.editor = "nvim";
    };
  };

  programs.gh.enable = true;
}
