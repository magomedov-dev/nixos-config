# Настройки языков Zed (data-файл, импортируется из default.nix — НЕ модуль).
#
# Осталась только привязка LSP-серверов; форматтеры (ruff/nixfmt) и путь к
# бинарникам (binary.path_lookup) здесь больше не прописаны — действуют
# настройки Zed по умолчанию, пакеты ставит cli/dev-tools.nix.
# Python: серверы ruff + ty; Nix: сервер nixd (nil явно исключён —
# nixd основной), его форматтер nixfmt задан в lsp.nix.
{
  languages = {

    Python = {
      language_servers = [
        "ruff"
        "ty"
      ];
    };

    Nix = {
      language_servers = [
        "nixd"
        "!nil"
      ];
    };
  };
}
