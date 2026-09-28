# Git + GitHub CLI (gh).
#
# Идентичности (user.name/user.email) здесь НЕТ — она задаётся по-хосту в
# users/magomedov/default.nix. core.editor = nvim — редактор коммит-сообщений
# (сам nvim в PATH приходит из nixvim, modules/home/editor/neovim.nix).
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
