# Yazi — терминальный файловый менеджер (Rust, async IO, предпросмотр).
#
# Запуск: `y` (fish-обёртка из HM-интеграции; выход в вызвавшую директорию
# через --cwd-file) или `yazi` напрямую (тогда cwd не меняется).
#
# Зависимости для предпросмотра (по умолчанию в системе уже есть):
#   ffmpegthumbnailer — превью видео; fd/rg/fzf — поиск и навигация;
#   chafa/fzf — из cli/media-tools.nix и shell/fish.nix;
#   file — определяется пакетом file (в базовой системе NixOS).
# Изображения в терминале: ghostty поддерживает kitty-протокол — yazi
# определит его сам (YAZI_FILE_ONE и т.п. не требуется).
#
# Конфиги пишутся HM в TOML: settings → yazi.toml, theme → theme.toml,
# keymap → keymap.toml. Полные справочники:
#   https://yazi-rs.github.io/docs/configuration/yazi
#   https://yazi-rs.github.io/docs/configuration/theme
#   https://yazi-rs.github.io/docs/configuration/keymap
#
# Тема — зеркало Gruvbox Material Hard (modules/home/theme/gruvbox-material-hard.nix),
# собрана из theme-атрибутов файла (править цвета — только там).
{ ... }:

let
  # Единая тема (см. файл — править цвета только там):
  theme = import ../theme/gruvbox-material-hard.nix;
in
{
  programs.yazi = {
    enable = true;
    enableFishIntegration = true; # fish-функция `y`: выход в директорию из yazi
    shellWrapperName = "y"; # имя обёртки (дефолт — тоже y, зафиксировано явно)

    # ------------------------------------------------------------------
    # yazi.toml — поведение
    # ------------------------------------------------------------------
    settings = {
      mgr = {
        ratio = [
          1
          4
          3
        ]; # ширина колонок: родитель / текущая / предпросмотр
        sort_by = "natural";
        sort_dir_first = true;
        show_hidden = false;
        show_symlink = true;
        scrolloff = 5; # курсор не прилипает к краям списка
      };

      preview = {
        wrap = "no";
        tab_size = 2;
        max_width = 1000;
        max_height = 1000;
        image_filter = "triangle";
        image_quality = 75;
        ueberzug_scale = 1;
        ueberzug_offset = [
          0
          0
          0
          0
        ];
      };

      tasks = {
        micro_workers = 10;
        macro_workers = 25;
        bizarre_retry = 5;
        image_alloc = 536870912; # 512 MiB на декодирование картинок
        image_bound = [
          0
          0
        ];
      };
    };

    # ------------------------------------------------------------------
    # theme.toml — цвета (зеркало Gruvbox Material Hard)
    # ------------------------------------------------------------------
    theme = {
      # Боковые указатели активной строки в колонках
      indicator = {
        parent = {
          fg = theme.softBackground;
        }; # bg1
        current = {
          fg = theme.accent;
        }; # жёлтый
        preview = {
          fg = theme.softBackground;
        };
      };

      # Границы панелей
      mgr = {
        border_style = {
          fg = theme.borderDim;
        }; # bg3
        border_symbol = "│";
      };

      # Статусная строка: сплошной фон softBackground, акцент на mode
      status = {
        overall = {
          fg = theme.foreground;
          bg = theme.softBackground; # bg1
        };
        sep_left = {
          open = "";
          close = "";
        };
        sep_right = {
          open = "";
          close = "";
        };
        perm_sep = {
          fg = theme.borderDim;
        };
        perm_type = {
          fg = theme.accent;
        };
        perm_read = {
          fg = theme.foreground;
        };
        perm_write = {
          fg = theme.accent;
        };
        perm_exec = {
          fg = theme.green;
        };
        progress_label = {
          fg = theme.accentText;
          bg = theme.accent;
          bold = true;
        };
        progress_normal = {
          fg = theme.accent;
          bg = theme.borderDim;
        };
        progress_error = {
          fg = theme.red;
        };
      };

      # Вкладки (внутри yazi)
      tabs = {
        active = {
          fg = theme.accentText;
          bg = theme.accent;
          bold = true;
        };
        inactive = {
          fg = theme.foreground;
          bg = theme.borderDim;
        };
      };

      # Модальные строки (Normal/Select/Unset): main — активная часть
      mode = {
        normal_main = {
          fg = theme.accentText;
          bg = theme.accent;
          bold = true;
        };
        normal_alt = {
          fg = theme.accent;
          bg = theme.borderDim;
        };
        select_main = {
          fg = theme.accentText;
          bg = theme.green;
          bold = true;
        };
        select_alt = {
          fg = theme.green;
          bg = theme.borderDim;
        };
        unset_main = {
          fg = theme.accentText;
          bg = theme.red;
          bold = true;
        };
        unset_alt = {
          fg = theme.red;
          bg = theme.borderDim;
        };
      };

      # Подсказки клавиш (который-бар)
      which = {
        border = {
          fg = theme.borderDim;
        };
        mask = {
          bg = theme.softBackground;
        };
        cand = {
          fg = theme.accent;
        };
        rest = {
          fg = theme.foreground;
        };
        desc = {
          fg = theme.foreground;
        };
        separator = "  ";
        separator_style = {
          fg = theme.borderDim;
        };
      };

      # Диалоги подтверждения
      confirm = {
        border = {
          fg = theme.accent;
        };
        title = {
          fg = theme.accent;
          bold = true;
        };
        body = {
          fg = theme.foreground;
        };
        list = {
          fg = theme.foreground;
        };
        btn_yes = {
          fg = theme.accentText;
          bg = theme.accent;
          bold = true;
        };
        btn_no = {
          fg = theme.accent;
        };
        btn_labels = [
          "  [Y] Да  "
          "  [N] Нет  "
        ];
      };

      # Всплывающие уведомления
      notify = {
        title_info = {
          fg = theme.blue;
          bold = true;
        };
        title_warn = {
          fg = theme.yellow;
          bold = true;
        };
        title_error = {
          fg = theme.red;
          bold = true;
        };
      };

      # Таблица «spot» (пробел по файлу): рамка и заголовок — акцент
      spot = {
        border = {
          fg = theme.accent;
        };
        title = {
          fg = theme.accent;
          bold = true;
        };
      };

      # Диалог выбора
      pick = {
        border = {
          fg = theme.accent;
        };
        active = {
          fg = theme.accentText;
          bg = theme.accent;
        };
        inactive = {
          fg = theme.foreground;
        };
      };

      # Строка ввода (переименование, создание, фильтр)
      input = {
        border = {
          fg = theme.accent;
        };
        title = {
          fg = theme.accent;
        };
        value = {
          fg = theme.foreground;
        };
        selected = {
          bg = theme.selectionBackground;
        };
      };

      # Панель задач (копирование/перемещение)
      tasks = {
        border = {
          fg = theme.accent;
        };
        title = {
          fg = theme.accent;
        };
        hovered = {
          fg = theme.accentText;
          bg = theme.accent;
        };
      };

      # Справка (?)
      help = {
        border = {
          fg = theme.accent;
        };
        chord = {
          fg = theme.accent;
        };
        action = {
          fg = theme.foreground;
        };
        hovered = {
          fg = theme.accentText;
          bg = theme.accent;
        };
      };
    };

    # ------------------------------------------------------------------
    # keymap.toml — не задаём: дефолты yazi (навигация hjkl, Enter, . —
    # скрытые файлы, Tab — выделение, пробел — spot) полны; добавлять
    # свои бинды здесь: https://yazi-rs.github.io/docs/configuration/keymap
    # ------------------------------------------------------------------
  };
}
