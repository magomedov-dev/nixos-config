# Zed-тема "Gruvbox Material Hard" — зеркало modules/home/theme/gruvbox-material-hard.nix.
#
# Это ФАЙЛ-ДАННЫХ, импортируется через `import ./themes.nix` из zed/default.nix
# (в imports НЕ добавлять). Формат: https://zed.dev/schema/themes/v0.2.0.json.
#
# Цвета НЕ дублируются вручную: базовые/UI-слоты берутся из файла темы
# (theme = import ../theme/gruvbox-material-hard.nix), синт-маппинги ниже —
# из colors/gruvbox-material.vim (sainnhe/gruvbox-material, dark hard):
#   keyword/statement → red, operator/tag/label/title → orange,
#   type/special → yellow, function/string → green, constant → aqua,
#   identifier/property/variable → blue, boolean/number/preproc → purple,
#   comment → grey1, diagnostic-фоны → bg_visual_* из upstream.
# Отступ-syntax (4-й элемент) не используется — colorscheme не задаёт.
let
  theme = import ../../theme/gruvbox-material-hard.nix;

  # Нормализация: Zed принимает "#RRGGBB"; добавляем альфу "FF" там, где
  # нужна непрозрачность, и берём цвета из файла темы как есть.
  c = theme;
  ui = {
    bg0 = c.background; # #1d2021 — фон редактора
    bg1 = c.softBackground; # #282828 — приподнятые поверхности
    bg3 = c.borderDim; # #3c3836 — рамки/визуал
    bg5 = c.border; # #504945 — номера строк/борды
    statusline = "#32302f"; # bg_statusline2 (hard)
    fg0 = c.foreground; # #d4be98
    fg1 = "#ddc7a1"; # fg1 (hard) — активные элементы
    grey0 = "#7c6f64";
    grey1 = "#928374";
    grey2 = "#a89984";
    # Фоны визуальных выделений/диагностики (hard):
    visualRed = "#442e2d";
    visualYellow = "#473c29";
    visualGreen = "#333e34";
    visualBlue = "#2e3b3b";
    visualPurple = "#3c333b";
    diffRed = "#3c1f1e";
    diffGreen = "#32361a";
    diffBlue = "#0d3138";
  };

  # Синтаксическая раскраска (взята из vim-colorscheme, см. шапку).
  # font_style/font_weight: null = наследуется; строки = "italic"/"normal", 700 = bold.
  syntax = {
    attribute = {
      color = c.orange;
      font_style = null;
      font_weight = null;
    };
    boolean = {
      color = c.purple;
      font_style = null;
      font_weight = null;
    };
    comment = {
      color = ui.grey1;
      font_style = "italic";
      font_weight = null;
    };
    "comment.doc" = {
      color = ui.grey1;
      font_style = "italic";
      font_weight = null;
    };
    constant = {
      color = c.cyan;
      font_style = null;
      font_weight = null;
    };
    constructor = {
      color = c.green;
      font_style = null;
      font_weight = null;
    };
    embedded = {
      color = c.green;
      font_style = null;
      font_weight = null;
    };
    emphasis = {
      color = ui.fg1;
      font_style = "italic";
      font_weight = null;
    };
    "emphasis.strong" = {
      color = ui.fg1;
      font_style = null;
      font_weight = 700;
    };
    function = {
      color = c.green;
      font_style = null;
      font_weight = null;
    };
    "function.definition" = {
      color = c.green;
      font_style = null;
      font_weight = null;
    };
    "function.special" = {
      color = c.yellow;
      font_style = null;
      font_weight = null;
    };
    hint = {
      color = c.cyan;
      font_style = null;
      font_weight = null;
    };
    keyword = {
      color = c.red;
      font_style = null;
      font_weight = null;
    };
    label = {
      color = c.orange;
      font_style = null;
      font_weight = null;
    };
    link_text = {
      color = c.blue;
      font_style = null;
      font_weight = null;
    };
    link_uri = {
      color = c.blue;
      font_style = null;
      font_weight = null;
    };
    number = {
      color = c.purple;
      font_style = null;
      font_weight = null;
    };
    operator = {
      color = c.orange;
      font_style = null;
      font_weight = null;
    };
    predictive = {
      color = ui.grey0;
      font_style = "italic";
      font_weight = null;
    };
    property = {
      color = c.blue;
      font_style = null;
      font_weight = null;
    };
    punctuation = {
      color = ui.fg0;
      font_style = null;
      font_weight = null;
    };
    "punctuation.bracket" = {
      color = ui.fg0;
      font_style = null;
      font_weight = null;
    };
    "punctuation.delimiter" = {
      color = ui.fg0;
      font_style = null;
      font_weight = null;
    };
    "punctuation.list_marker" = {
      color = c.orange;
      font_style = null;
      font_weight = null;
    };
    "punctuation.special" = {
      color = c.yellow;
      font_style = null;
      font_weight = null;
    };
    string = {
      color = c.green;
      font_style = null;
      font_weight = null;
    };
    "string.escape" = {
      color = c.yellow;
      font_style = null;
      font_weight = null;
    };
    "string.regex" = {
      color = c.cyan;
      font_style = null;
      font_weight = null;
    };
    "string.special" = {
      color = c.cyan;
      font_style = null;
      font_weight = null;
    };
    "string.special.symbol" = {
      color = c.cyan;
      font_style = null;
      font_weight = null;
    };
    tag = {
      color = c.orange;
      font_style = null;
      font_weight = null;
    };
    "text.literal" = {
      color = c.green;
      font_style = null;
      font_weight = null;
    };
    title = {
      color = c.orange;
      font_style = null;
      font_weight = 700;
    };
    type = {
      color = c.yellow;
      font_style = null;
      font_weight = null;
    };
    "type.builtin" = {
      color = c.yellow;
      font_style = null;
      font_weight = null;
    };
    "type.interface" = {
      color = c.yellow;
      font_style = null;
      font_weight = null;
    };
    "type.enum" = {
      color = c.yellow;
      font_style = null;
      font_weight = null;
    };
    "type.enum.member" = {
      color = c.purple;
      font_style = null;
      font_weight = null;
    };
    "type.parameter" = {
      color = c.blue;
      font_style = null;
      font_weight = null;
    };
    variable = {
      color = c.blue;
      font_style = null;
      font_weight = null;
    };
    "variable.special" = {
      color = c.purple;
      font_style = null;
      font_weight = null;
    };
    variant = {
      color = c.purple;
      font_style = null;
      font_weight = null;
    };
    lifetime = {
      color = c.cyan;
      font_style = "italic";
      font_weight = null;
    };
    namespace = {
      color = c.purple;
      font_style = null;
      font_weight = null;
    };
    selector = {
      color = c.orange;
      font_style = null;
      font_weight = null;
    };
    "selector.pseudo" = {
      color = c.orange;
      font_style = null;
      font_weight = null;
    };
  };
in
{
  gruvbox-material-hard = {
    "$schema" = "https://zed.dev/schema/themes/v0.2.0.json";
    "name" = "Gruvbox Material Hard";
    "author" = "magomedov <magomedov.dev@proton.me>";
    "themes" = [
      {
        "name" = "Gruvbox Material Hard";
        "appearance" = "dark";
        "style" = {
          # --- Рамки/поверхности ---
          "border" = ui.bg3;
          "border.variant" = ui.bg3;
          "border.focused" = c.accent;
          "border.selected" = c.accent;
          "border.transparent" = "#00000000";
          "border.disabled" = null;
          "elevated_surface.background" = ui.bg1;
          "surface.background" = ui.bg1;
          "background" = "${ui.bg0}FF";
          "element.background" = ui.bg3;
          "element.hover" = "${ui.bg3}FF";
          "element.active" = "${ui.bg5}FF";
          "element.selected" = ui.bg5;
          "element.disabled" = ui.bg1;
          "drop_target.background" = "#d4be9825";
          "ghost_element.background" = "#00000000";
          "ghost_element.hover" = "${ui.bg3}FF";
          "ghost_element.active" = "${ui.bg5}FF";
          "ghost_element.selected" = ui.bg5;
          "ghost_element.disabled" = null;

          # --- Текст ---
          "text" = "${ui.fg0}FF";
          "text.muted" = ui.grey1;
          "text.placeholder" = "${ui.grey0}FF";
          "text.disabled" = ui.grey1;
          "text.accent" = "${c.accent}FF";
          "icon" = "#ffffffff";
          "icon.muted" = ui.grey1;
          "icon.disabled" = null;
          "icon.placeholder" = null;
          "icon.accent" = null;

          # --- Панели/статус/табы ---
          "status_bar.background" = ui.statusline;
          "title_bar.background" = ui.statusline;
          "title_bar.inactive_background" = ui.statusline;
          "toolbar.background" = "${ui.bg0}FF";
          "tab_bar.background" = "${ui.bg0}FF";
          "tab.inactive_background" = "${ui.bg0}FF";
          "tab.active_background" = "${ui.bg1}FF";
          "search.match_background" = ui.visualYellow;
          "search.active_match_background" = ui.visualBlue;
          "panel.background" = "${ui.bg0}FF";
          "panel.focused_border" = c.accent;
          "pane.focused_border" = c.accent;
          "scrollbar.thumb.background" = "#ffffff26";
          "scrollbar.thumb.hover_background" = "#ffffff40";
          "scrollbar.thumb.active_background" = "#ffffff60";
          "scrollbar.thumb.border" = "#00000000";
          "scrollbar.track.background" = "#00000000";
          "scrollbar.track.border" = "#00000000";

          # --- Редактор ---
          "editor.foreground" = "${ui.fg0}FF";
          "editor.background" = "${ui.bg0}FF";
          "editor.gutter.background" = "${ui.bg0}FF";
          "editor.subheader.background" = ui.bg1;
          "editor.active_line.background" = "${ui.bg1}FF";
          "editor.highlighted_line.background" = ui.visualGreen;
          "editor.line_number" = ui.bg5;
          "editor.active_line_number" = ui.fg1;
          "editor.hover_line_number" = null;
          "editor.invisible" = ui.grey0;
          "editor.wrap_guide" = ui.bg3;
          "editor.active_wrap_guide" = null;
          "editor.document_highlight.read_background" = ui.visualBlue;
          "editor.document_highlight.write_background" = ui.visualRed;

          # --- Терминал (встроенный в Zed): слоты = файл темы ---
          "terminal.background" = "${ui.bg0}FF";
          "terminal.foreground" = ui.fg0;
          "terminal.bright_foreground" = ui.fg1;
          "terminal.dim_foreground" = ui.grey1;
          "terminal.ansi.black" = c.black;
          "terminal.ansi.bright_black" = c.brightBlack;
          "terminal.ansi.dim_black" = "#141617";
          "terminal.ansi.red" = c.red;
          "terminal.ansi.bright_red" = c.brightRed;
          "terminal.ansi.dim_red" = "#c14a4a";
          "terminal.ansi.green" = c.green;
          "terminal.ansi.bright_green" = c.brightGreen;
          "terminal.ansi.dim_green" = "#6c782e";
          "terminal.ansi.yellow" = c.yellow;
          "terminal.ansi.bright_yellow" = c.brightYellow;
          "terminal.ansi.dim_yellow" = "#b47109";
          "terminal.ansi.blue" = c.blue;
          "terminal.ansi.bright_blue" = c.brightBlue;
          "terminal.ansi.dim_blue" = "#45707a";
          "terminal.ansi.magenta" = c.magenta;
          "terminal.ansi.bright_magenta" = c.brightMagenta;
          "terminal.ansi.dim_magenta" = "#945e80";
          "terminal.ansi.cyan" = c.cyan;
          "terminal.ansi.bright_cyan" = c.brightCyan;
          "terminal.ansi.dim_cyan" = "#4c7a5d";
          "terminal.ansi.white" = c.white;
          "terminal.ansi.bright_white" = c.brightWhite;
          "terminal.ansi.dim_white" = ui.grey0;

          # --- Ссылки/версионирование ---
          "link_text.hover" = c.blue;
          "version_control.added" = c.green;
          "version_control.modified" = c.blue;
          "version_control.deleted" = c.red;
          "version_control.word_added" = "${ui.diffGreen}FF";
          "version_control.word_deleted" = "${ui.diffRed}FF";
          "version_control.conflict_marker.ours" = null;
          "version_control.conflict_marker.theirs" = null;

          # --- Статусы ---
          "conflict" = c.yellow;
          "conflict.background" = null;
          "conflict.border" = null;
          "created" = c.green;
          "created.background" = ui.diffGreen;
          "created.border" = null;
          "deleted" = c.red;
          "deleted.background" = ui.diffRed;
          "deleted.border" = null;
          "error" = "${c.red}FF";
          "error.background" = "${ui.visualRed}FF";
          "error.border" = c.red;
          "hidden" = ui.grey0;
          "hidden.background" = null;
          "hidden.border" = null;
          "hint" = "${c.cyan}FF";
          "hint.background" = "${ui.visualPurple}FF";
          "hint.border" = c.cyan;
          "ignored" = ui.grey0;
          "ignored.background" = null;
          "ignored.border" = null;
          "info" = "${c.blue}FF";
          "info.background" = "${ui.visualBlue}FF";
          "info.border" = c.blue;
          "modified" = "${c.blue}FF";
          "modified.background" = null;
          "modified.border" = null;
          "predictive" = ui.grey0;
          "predictive.background" = null;
          "predictive.border" = null;
          "renamed" = null;
          "renamed.background" = null;
          "renamed.border" = null;
          "success" = c.green;
          "success.background" = ui.diffGreen;
          "success.border" = null;
          "unreachable" = null;
          "unreachable.background" = null;
          "unreachable.border" = null;
          "warning" = "${c.yellow}FF";
          "warning.background" = "${ui.visualYellow}FF";
          "warning.border" = c.yellow;

          # --- Vim-режимы (курсорные плашки) ---
          "vim.normal.foreground" = ui.bg0;
          "vim.insert.foreground" = ui.bg0;
          "vim.visual.foreground" = ui.bg0;
          "vim.replace.foreground" = ui.bg0;
          "vim.visual_line.foreground" = ui.bg0;
          "vim.visual_block.foreground" = ui.bg0;
          "vim.helix_select.foreground" = ui.bg0;
          "vim.helix_normal.foreground" = ui.bg0;
          "vim.normal.background" = c.green;
          "vim.insert.background" = c.yellow;
          "vim.visual.background" = c.blue;
          "vim.replace.background" = c.red;
          "vim.visual_line.background" = c.blue;
          "vim.visual_block.background" = c.blue;
          "vim.helix_select.background" = c.blue;
          "vim.helix_normal.background" = c.green;

          # --- Diff-ханки ---
          "editor.diff_hunk.added.background" = ui.diffGreen;
          "editor.diff_hunk.added.hollow_background" = ui.diffGreen;
          "editor.diff_hunk.added.hollow_border" = ui.diffGreen;
          "editor.diff_hunk.deleted.background" = ui.diffRed;
          "editor.diff_hunk.deleted.hollow_background" = ui.diffRed;
          "editor.diff_hunk.deleted.hollow_border" = ui.diffRed;

          # --- Игроки (мультикурсоры) и акценты ---
          "players" = [
            {
              "cursor" = "${ui.fg0}FF";
              "background" = "${ui.fg0}FF";
              "selection" = "${ui.bg3}FF";
            }
            {
              "cursor" = "${c.green}FF";
              "background" = "${c.green}FF";
              "selection" = "${ui.visualGreen}FF";
            }
            {
              "cursor" = "${c.red}FF";
              "background" = "${c.red}FF";
              "selection" = "${ui.visualRed}FF";
            }
            {
              "cursor" = "${c.magenta}FF";
              "background" = "${c.magenta}FF";
              "selection" = "${ui.visualPurple}FF";
            }
            {
              "cursor" = "${c.orange}FF";
              "background" = "${c.orange}FF";
              "selection" = "${ui.visualYellow}FF";
            }
            {
              "cursor" = "${c.cyan}FF";
              "background" = "${c.cyan}FF";
              "selection" = "${ui.visualBlue}FF";
            }
            {
              "cursor" = "${c.blue}FF";
              "background" = "${c.blue}FF";
              "selection" = "${ui.visualBlue}FF";
            }
          ];
          "accents" = [
            c.green
            c.red
            c.magenta
            c.orange
            c.cyan
            c.blue
            c.accent
          ];

          # --- Синтаксис ---
          "syntax" = syntax;
        };
      }
    ];
  };
}
