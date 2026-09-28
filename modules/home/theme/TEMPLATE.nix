# ============================================================================
# ШАБЛОН ТЕМЫ для терминала, шелла, файл-менеджера и редакторов.
#
# Это ФАЙЛ-ДАННЫХ (attrset), НЕ home-manager-модуль — не добавлять в imports!
# Импортируется напрямую туда, где нужны цвета: `import ../theme/<имя>.nix`.
#
# Как завести новую тему:
#   1. Скопируйте этот файл: cp TEMPLATE.nix <имя-темы>.nix (например
#      gruvbox-dark.nix) и заполните цвета вместо плейсхолдеров.
#   2. Переключите тему у потребителей — они берут файл из ОДНОЙ переменной:
#      - modules/home/terminal/ghostty.nix   (палитра ghostty через
#        programs.ghostty.themes + OSC-зеркало)
#      - modules/home/shell/fish.nix         (OSC-палитра в функции theme)
#      - modules/home/terminal/zellij.nix    (themes.<имя>)
#      - modules/home/terminal/yazi.nix      (programs.yazi.theme)
#      - modules/home/editor/neovim.nix      (colorschemes.* — имя схемы
#        nixvim подбирается отдельно, см. комментарий там)
#      - modules/home/editor/zed/themes.nix  (полная Zed-тема; собирается
#        из этого attrset в том же файле)
#   3. Проверки: nixfmt, nix-instantiate --parse, eval — как у модулей.
#
# Соглашения:
#   - Все цвета — строки "#rrggbb" (нижний регистр, без альфы).
#   - Значения ниже — плейсхолдеры: копия Gruvbox Dark (morhetz/gruvbox).
#     Замените их на свою палитру.
#
# Слоты (единые для всех потребителей):
#   База:
#     background / foreground     — фон окна и основной текст
#     cursorColor / cursorText    — курсор и текст под ним
#     selectionBackground/-Foreground — выделение
#   Акцент:
#     accent                      — фирменный цвет темы (курсор, яркие
#                                   элементы, плейсхолдеры в UI)
#     accentText                  — читаемый текст на фоне accent
#   ANSI 0–7 (normal) и 8–15 (bright):
#     black red green yellow blue magenta cyan white
#     brightBlack brightRed brightGreen brightYellow brightBlue
#     brightMagenta brightCyan brightWhite
#   Допы (используются, если потребитель умеет):
#     softBackground              — приподнятые поверхности (панели, status)
#     border / borderDim          — рамки активные / приглушённые
#     orange / purple             — 9-й и 5-й цвета для подсветки UI
#     blueDim                     — приглушённый синий (ссылки, вторичный)
# ============================================================================
{
  # --- База ---
  background = "#282828";
  foreground = "#ebdbb2";
  cursorColor = "#ebdbb2";
  cursorText = "#282828";
  selectionBackground = "#665c54";
  selectionForeground = "#ebdbb2";

  # --- Акцент ---
  accent = "#fabd2f"; # плейсхолдер: жёлтый gruvbox
  accentText = "#282828"; # текст на фоне accent (обычно = background)

  # --- ANSI 0–7 (normal) ---
  black = "#282828";
  red = "#cc241d";
  green = "#98971a";
  yellow = "#d79921";
  blue = "#458588";
  magenta = "#b16286";
  cyan = "#689d6a";
  white = "#a89984";

  # --- ANSI 8–15 (bright) ---
  brightBlack = "#928374";
  brightRed = "#fb4934";
  brightGreen = "#b8bb26";
  brightYellow = "#fabd2f";
  brightBlue = "#83a598";
  brightMagenta = "#d3869b";
  brightCyan = "#8ec07c";
  brightWhite = "#ebdbb2";

  # --- Допы ---
  softBackground = "#3c3836"; # приподнятые поверхности (bg1)
  border = "#665c54"; # активные рамки (bg3)
  borderDim = "#504945"; # приглушённые рамки (bg2)
  orange = "#fe8019"; # оранжевый (9-й цвет)
  purple = "#d3869b"; # пурпурный (5-й цвет)
  blueDim = "#458588"; # приглушённый синий (secondary)
}
