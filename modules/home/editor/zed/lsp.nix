# LSP-серверы Zed (data-файл, импортируется из default.nix — НЕ модуль).
#
# binary.path_lookup = true — сервер ищется в PATH (пакеты ставит
# cli/dev-tools.nix). ruff попутно организует импорты и чинит все файлы.
# Rust/C/C++ серверы убраны вместе с языковыми блоками в languages.nix.
{
  lsp = {

    ruff = {
      binary = {
        path_lookup = true;
      };
      settings = {
        organizeImports = true;
        fixAll = true;
      };
    };

    ty = {
      binary = {
        path_lookup = true;
      };
    };

    nixd = {
      binary = {
        path_lookup = true;
      };
      initialization_options = {
        formatting = {
          command = [ "nixfmt" ];
        };
      };
    };
  };

}
