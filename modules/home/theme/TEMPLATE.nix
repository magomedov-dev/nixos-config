# ============================================================================
# ШАБЛОН ТЕМЫ для терминала, шелла, файл-менеджера и редакторов.
#
# Это ФАЙЛ-ДАННЫХ (attrset), НЕ home-manager-модуль — не добавлять в imports!
# Импортируется напрямую туда, где нужны цвета: `import ../theme/<имя>.nix`.
#
# Как завести новую тему:
#   1. Скопируйте этот файл: cp TEMPLATE.nix <имя-темы>.nix (например
#      gruvbox-material-hard.nix) и заполните цвета вместо плейсхолдеров.
#   2. Переключите тему у потребителей — они берут файл из ОДНОЙ переменной:
#      - modules/home/terminal/ghostty.nix   (палитра ghostty через
#        programs.ghostty.themes + OSC-зеркало)
#      - modules/home/shell/fish.nix         (OSC-палитра в функции theme)
#      - modules/home/terminal/zellij.nix    (themes.<имя>)
#      - modules/home/terminal/yazi.nix      (programs.yazi.theme)
#      - modules/home/editor/neovim.nix      (colorschemes.* — имя схемы
#        nixvim подбирается отдельно, см. комментарий там)
#      - modules/home/editor/zed/themes.nix  (полная Zed-тема; builder
#        themeZed в том же файле собирает её из этого attrset)
#   3. Проверки: nixfmt, nix-instantiate --parse, eval — как у модулей.
#
# Соглашения:
#   - Все цвета — строки "#rrggbb" (нижний регистр, без альфы).
#   - Значения ниже — плейсхолдеры: копия материалов dark/hard темы
#     gruvbox-material. Замените их на свою палитру.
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
#     orange / purple             — 9-й и 5-й «material»-цвета для подсветки
#     blueDim                     — приглушённый синий (ссылки, вторичный)
# ============================================================================
{
  # --- База ---
  background = "#1d2021";
  foreground = "#d4be98";
  cursorColor = "#d4be98";
  cursorText = "#1d2021";
  selectionBackground = "#32302f";
  selectionForeground = "#d4be98";

  # --- Акцент ---
  accent = "#d8a657"; # плейсхолдер: жёлтый material
  accentText = "#1d2021"; # текст на фоне accent (обычно = background)

  # --- ANSI 0–7 (normal) ---
  black = "#504945";
  red = "#ea6962";
  green = "#a9b665";
  yellow = "#d8a657";
  blue = "#7daea3";
  magenta = "#d3869b";
  cyan = "#89b482";
  white = "#d4be98";

  # --- ANSI 8–15 (bright) ---
  brightBlack = "#7c6f64";
  brightRed = "#ea6962";
  brightGreen = "#a9b665";
  brightYellow = "#d8a657";
  brightBlue = "#7daea3";
  brightMagenta = "#d3869b";
  brightCyan = "#89b482";
  brightWhite = "#d4be98";

  # --- Допы ---
  softBackground = "#282828"; # приподнятые поверхности (bg1)
  border = "#504945"; # активные рамки (bg5)
  borderDim = "#3c3836"; # приглушённые рамки (bg3)
  orange = "#e78a4e"; # «material»-оранжевый (9-й цвет)
  purple = "#d3869b"; # «material»-пурпурный (5-й цвет)
  blueDim = "#45707a"; # приглушённый синий (light-палитра blue)
}
