# LSP-серверы Zed (data-файл, импортируется из default.nix — НЕ модуль).
#
# Остался nixd: initialization_options.formatting.command = nixfmt —
# так сервер отдаёт форматирование в nixfmt (nixfmt ставит cli/dev-tools.nix).
# Настройки ruff/ty и binary.path_lookup убраны — действуют дефолты Zed.
# Rust/C/C++ серверы убраны вместе с языковыми блоками в languages.nix.
{
  lsp = {

    nixd = {
      initialization_options = {
        formatting = {
          command = [ "nixfmt" ];
        };
      };
    };
  };

}
