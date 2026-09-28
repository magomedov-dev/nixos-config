# Тема "Gruvbox Material Hard" (dark, background=hard, palette=material).
#
# ЕДИНСТВЕННЫЙ источник цветов для терминала, шелла и редакторов — править
# цвета только здесь. Файл-данных (attrset), НЕ home-manager-модуль — не
# добавлять в imports! Потребители импортируют его напрямую:
#   - modules/home/terminal/ghostty.nix   — тема ghostty
#   - modules/home/shell/fish.nix         — OSC-палитра fish (theme_gruvbox)
#   - modules/home/terminal/zellij.nix    — тема zellij
#   - modules/home/terminal/yazi.nix      — тема yazi (programs.yazi.theme)
#   - modules/home/editor/neovim.nix      — colorscheme nixvim (см. коммент)
#   - modules/home/editor/zed/themes.nix  — Zed-тема (builder themeZed)
#
# Источник палитры: sainnhe/gruvbox-material (autoload/gruvbox_material.vim,
# get_palette('hard', 'material'), &background == 'dark'):
#   bg_dim #141617, bg0 #1d2021, bg1 #282828, bg3/bg4 #3c3836, bg5 #504945,
#   bg_statusline2 #32302f, bg_current_word #32302f;
#   fg0 #d4be98, fg1 #ddc7a1;
#   red #ea6962, orange #e78a4e, yellow #d8a657, green #a9b665,
#   aqua #89b482, blue #7daea3, purple #d3869b;
#   grey0 #7c6f64, grey1 #928374, grey2 #a89984.
# Терминальные слоты 0–15 — как их красит сам colorscheme (Terminal:-секция
# colors/gruvbox-material.vim): black = bg5, white/bright_white = fg0,
# цветные слоты normal = bright.
#
# Завести другую тему — по шаблону modules/home/theme/TEMPLATE.nix.
{
  # --- База ---
  background = "#1d2021"; # bg0 hard
  foreground = "#d4be98"; # fg0 material
  cursorColor = "#d4be98"; # fg0 (курсор схемы = реверс fg/bg)
  cursorText = "#1d2021"; # bg0
  selectionBackground = "#3c3836"; # Visual = bg3 (grey background)
  selectionForeground = "#d4be98"; # fg0

  # --- Акцент ---
  accent = "#d8a657"; # yellow material — фирменный жёлтый темы
  accentText = "#1d2021"; # bg0 — текст на фоне accent

  # --- ANSI 0–7 (normal); цветные = material-палитра ---
  black = "#504945"; # bg5 — так красит сам colorscheme
  red = "#ea6962";
  green = "#a9b665";
  yellow = "#d8a657";
  blue = "#7daea3";
  magenta = "#d3869b"; # purple
  cyan = "#89b482"; # aqua
  white = "#d4be98"; # fg0

  # --- ANSI 8–15 (bright); colorscheme дублирует цветные слоты ---
  brightBlack = "#7c6f64"; # grey0
  brightRed = "#ea6962";
  brightGreen = "#a9b665";
  brightYellow = "#d8a657";
  brightBlue = "#7daea3";
  brightMagenta = "#d3869b";
  brightCyan = "#89b482";
  brightWhite = "#d4be98"; # fg0

  # --- Допы ---
  softBackground = "#282828"; # bg1 — statusline/панели
  border = "#504945"; # bg5 — активные рамки (VertSplit)
  borderDim = "#3c3836"; # bg3 — приглушённые рамки
  orange = "#e78a4e"; # orange material (9-й цвет)
  purple = "#d3869b"; # purple material (5-й цвет)
  blueDim = "#45707a"; # blue light-палитры (ссылки, вторичный)
}
