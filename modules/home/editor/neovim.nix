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
    # же wl-copy). Серверы ruff/ty/lua-language-server/nixd nixvim добавляет
    # в PATH сам — у каждого servers.* есть свой package из nixpkgs, поэтому
    # дублировать их здесь не нужно.
    extraPackages = with pkgs; [
      wl-clipboard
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

    # Тема в тон остальному окружению: Gruvbox Material Hard — единый источник
    # цветов modules/home/theme/gruvbox-material-hard.nix (ghostty, fish,
    # zellij, yazi, Zed). settings.background = "hard" — самый тёмный вариант
    # палитры (bg0 #1d2021), задаёт g:gruvbox_material_background до загрузки
    # схемы (это g:-переменная, а не опция nixvim — поэтому через settings;
    # opts/фонового keys background у colorschemes.gruvbox-material НЕТ).
    colorschemes.gruvbox-material = {
      enable = true;
      settings.background = "hard";
    };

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

      # LSP через современный API vim.lsp.config/enable (nixvim сам
      # генерирует эти вызовы из servers.*). Старый путь
      # require('lspconfig').xxx.setup{} в extraConfigLua не использовать:
      # nvim-lspconfig объявил «framework» require('lspconfig') устаревшим
      # (удаление в v3.0.0), при старте nvim он пишет предупреждение.
      #   nixd  — Nix (пакет придёт из servers.nixd.package nixpkgs);
      #   ruff  — линтер/форматер Python (uv/ruff из cli/dev-tools.nix тот
      #           же пакет, сервер работает поверх проекта с pyproject.toml);
      #   ty    — тип-чекер Python от авторов ruff (Astral);
      #   lua_ls — Lua (в т.ч. для правок nvim-конфигов).
      lsp = {
        enable = true;
        servers = {
          nixd.enable = true;
          ruff.enable = true;
          ty.enable = true;
          lua_ls.enable = true;
        };
      };

      which-key.enable = true;
      lualine.enable = true;
      gitsigns.enable = true;
    };
  };
}
