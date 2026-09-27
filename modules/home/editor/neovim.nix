# Neovim через nixvim — декларативный конфиг целиком в nix store.
#
# Почему nixvim, а не programs.neovim.plugins: сохраняются ленивая загрузка
# плагинов и нормальный Lua-конфиг; всё собирается в store, treesitter-парсеры
# предсобраны, при первом запуске ничего не качается.
# Zed остаётся основным редактором — nvim для быстрых правок и SSH.
#
# Документация опций: https://nix-community.github.io/nixvim/
# Внимание: programs.neovim здесь НЕ включается (иначе будет второй nvim
# со своим сгенерированным init и конфликт конфигурации).
{ pkgs, ... }:

{
  programs.nixvim = {
    enable = true;
    viAlias = true;
    vimAlias = true;

    # nixvim по умолчанию собирает собственный nixpkgs (у него в flake свой
    # вход nixpkgs) — это лишний инстанс nixpkgs и предупреждение при сборке.
    # С home-manager.useGlobalPkgs = true берём общий pkgs системы: тот же
    # nixpkgs + оверлеи + allowUnfree, без второй оценки.
    nixpkgs.useGlobalPackages = true;

    # Wayland-буфер для копирования из nvim (zellij-модуль использует тот
    # же wl-copy); lua-language-server — для правок lua-конфигов (например,
    # этого nvim'а, через lspconfig в extraConfigLua).
    extraPackages = with pkgs; [
      wl-clipboard
      lua-language-server
    ];

    globals = {
      mapleader = " ";
      maplocalleader = " ";
    };

    opts = {
      number = true;
      relativenumber = true;
      shiftwidth = 2;
      tabstop = 2;
      expandtab = true;
      signcolumn = "yes";
      updatetime = 250;
      timeoutlen = 400;
      undofile = true;
      ignorecase = true;
      smartcase = true;
    };

    # Тема в тон остальному окружению (Zed — Gruvbox, zellij — gruvbox).
    colorschemes.gruvbox.enable = true;

    plugins = {
      web-devicons.enable = true;

      telescope = {
        enable = true;
        keymaps = {
          "<leader>ff" = "find_files";
          "<leader>fg" = "live_grep";
          "<leader>fb" = "buffers";
          "<leader>fh" = "help_tags";
        };
      };

      treesitter.enable = true;

      # LSP-серверы берутся из PATH: nixd приходит из cli/dev-tools.nix,
      # lua-language-server добавлен в extraPackages выше.
      lsp = {
        enable = true;
        servers = {
          nixd.enable = true;
        };
      };

      which-key.enable = true;
      lualine.enable = true;
      gitsigns.enable = true;
    };

    # lua-language-server берётся из extraPackages выше; без этого вызова
    # nvim-lspconfig не запустит его (сервер не включён в servers).
    extraConfigLua = ''
      require'lspconfig'.lua_ls.setup{}
    '';
  };
}
