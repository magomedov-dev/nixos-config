# Настройки языков Zed (data-файл, импортируется из default.nix — НЕ модуль).
#
# Python: форматтер ruff, серверы ruff + ty (пакеты из cli/dev-tools.nix,
# Zed находит их в PATH).
# Nix: форматтер nixfmt, сервер nixd (nil явно исключён — nixd основной).
# Rust и C/C++ убраны: тулчейны в системе не держим, добавляются точечно
# при необходимости (плюс блоки Rust/C/C++ в lsp.nix).
{
  languages = {

    Python = {
      format_on_save = "on";
      formatter = {
        external = {
          command = "ruff";
          arguments = [
            "format"
            "--stdin-filename"
            "{buffer_path}"
          ];
        };
      };
      language_servers = [
        "ruff"
        "ty"
      ];
    };

    Nix = {
      format_on_save = "on";
      formatter = {
        external = {
          command = "nixfmt";
        };
      };
      language_servers = [
        "nixd"
        "!nil"
      ];
    };
  };
}
