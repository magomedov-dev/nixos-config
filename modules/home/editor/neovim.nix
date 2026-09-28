# Neovim через nixvim — декларативный конфиг целиком в nix store.
#
# Почему nixvim, а не programs.neovim.plugins: сохраняются ленивая загрузка
# плагинов и нормальный Lua-конфиг; всё собирается в store, treesitter-парсеры
# предсобраны, при первом запуске ничего не качается.
# Zed остаётся основным редактором — nvim для быстрых правок и SSH.
#
# Состав: тема gruvbox-material-hard, файловое дерево neo-tree (<leader>e),
# telescope, LSP (nixd/ruff/ty/lua_ls) с биндами, автодополнение blink-cmp,
# форматирование conform (ruff/nixfmt/stylua), treesitter, which-key,
# lualine, gitsigns. Полная карта биндов — в knowledge.md.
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
    # в PATH сам — у каждого servers.* есть свой package из nixpkgs. Форматтеры
    # для conform-nvim (ruff/stylua/nixfmt) тоже приходят из своих модулей:
    # conform тянет их по имени через formatters.* (см. ниже). Здесь — только
    # то, что не покрыто модулями.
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

        # ----------------------------------------------------------------
        # Бинды LSP: регистрируются на LspAttach (сработают для любого
        # сервера — nixd, ruff, ty, lua_ls). Дефолтов у nixvim НЕТ — без
        # этого блока единственный способ дотянуться до LSP — :lua-команды.
        # ----------------------------------------------------------------
        keymaps = {
          lspBuf = {
            gd = "definition"; # переход к определению
            gD = "declaration";
            gr = "references"; # все использования (quickfix)
            gi = "implementation";
            gt = "type_definition";
            K = "hover"; # документация под курсором
            # code action — быстрые фиксы (ruff: Autofix/Organize imports)
            "<leader>ca" = "code_action";
            # rename символа во всех местах проекта
            "<leader>rn" = "rename";
          };
          diagnostic = {
            "[d" = "goto_prev"; # предыдущая ошибка/предупреждение
            "]d" = "goto_next"; # следующая
            "<leader>e" = "open_float"; # текст диагностики в плавающем окне
            "<leader>q" = "setloclist"; # все диагностики буфера в loclist
          };
        };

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

      # ------------------------------------------------------------------
      # Автодополнение: blink-cmp (современная замена nvim-cmp, рекомендована
      # nixvim). Источники по умолчанию: lsp, path, snippets, buffer — их
      # хватает. Пресет super-tab: Tab/Shift+Tab листают меню, Enter — выбор.
      # ------------------------------------------------------------------
      blink-cmp = {
        enable = true;
        settings = {
          keymap.preset = "super-tab";
          completion.documentation.auto_show = true; # доку — сразу в меню
          signature.enabled = true; # сигнатура функции во время ввода аргументов
        };
      };

      # ------------------------------------------------------------------
      # Файловое дерево: neo-tree. Сайдбар слева со структурой открытой
      # директории (+ источники buffers/git_status). Открытие по <leader>e
      # (toggle) и <leader>o (фокус на дерево, без смены корня). reveal —
      # подсветить текущий файл в дереве. Корень дерева = cwd nvim.
      # ------------------------------------------------------------------
      neo-tree = {
        enable = true;
        settings = {
          close_if_last_window = true; # дерево не держит сессию без файлов
          window = {
            width = 30;
            mappings = {
              "<cr>" = "open"; # Enter/стрелки — как в файловых менеджерах
              "<2-LeftMouse>" = "open";
            };
          };
          filesystem = {
            follow_current_file = {
              enabled = true; # дерево следует за открытым файлом
              leave_dirs_open = true;
            };
            use_libuv_file_watcher = true; # авто-refresh при изменениях на диске
          };
        };
      };

      # ------------------------------------------------------------------
      # Форматирование: conform-nvim. ruff — форматтер Python (тот же бинарь
      # из servers.ruff.package), nixfmt — Nix (из cli/dev-tools.nix).
      # lsp_fallback = true: если форматтера под filetype нет, пробует
      # LSP-форматирование сервера.
      # ------------------------------------------------------------------
      conform-nvim = {
        enable = true;
        settings = {
          formatters_by_ft = {
            python = [ "ruff" ];
            nix = [ "nixfmt" ];
            lua = [ "stylua" ];
          };
          # ruff/stylua/nixfmt быстрые — формат при сохранении безопасен;
          # lsp_fallback покрывает файлы без своего форматтера.
          format_on_save = {
            timeout_ms = 500;
            lsp_fallback = true;
          };
        };
      };
    };

    # ----------------------------------------------------------------------
    # Глобальные бинды (вНЕ plugins — это опция верхнего уровня nixvim).
    # neo-tree: <leader>e — показать/скрыть панель структуры каталога,
    # <leader>o — фокус на дерево (источники: файлы/буферы/git-статус).
    # ----------------------------------------------------------------------
    keymaps = [
      {
        key = "<leader>e";
        action = "<CMD>Neotree toggle<CR>";
        options.desc = "Toggle file tree";
      }
      {
        key = "<leader>o";
        action = "<CMD>Neotree focus<CR>";
        options.desc = "Focus file tree";
      }
      # Форматировать текущий буфер вручную (conform)
      {
        key = "<leader>mp";
        action = "<CMD>lua require('conform').format({ async = true, lsp_fallback = true })<CR>";
        options.desc = "Format buffer (conform)";
      }
    ];
  };
}
