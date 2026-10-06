# Инструменты разработки: Python-стек, Nix-стек, окружения.
#
# Разделение с editor/neovim.nix: LSP-серверы (nixd, ruff, ty, lua_ls)
# НЕ duplicируются здесь — nixvim добавляет их в PATH сам через
# lsp.servers.*.package. Здесь — CLI-версии инструментов, полезные
# вне редактора (ruff/ty как линтер в хуках и CI, uv для управления
# проектами).
#
# Что убрано и почему: rustup/clang-tools — тулчейны ставятся проектами
# через devenv/flake-devshell, держать их глобально = дублирование;
# opencode переехал в cli/ai-agents.nix (там же claude-code/freebuff/pi
# из flake-входа llm-agents), bitwarden-cli вынесен из постоянного набора.
{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # --- Python (astral stack + uv) ---
    uv # менеджер проектов/окружений/зависимостей Python (pip+venv+poetry в одном)
    ruff # линтер+форматер Python (CLI-версия; LSP-версия включена в nixvim)
    ty # тип-чекер Python от авторов ruff (LSP-версия тоже в nixvim)

    # --- Nix ---
    nixd # LSP-сервер Nix (CLI-версия; используется nvim/Zed как сервер из PATH)
    nixfmt # официальный форматтер Nix (RFC-style)

    devenv # декларативные dev-окружения на базе nix (devenv shell)

    cloc # подсчёт строк кода по языкам
  ];
}
