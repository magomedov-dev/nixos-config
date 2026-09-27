# Единая цветовая тема "Anthropic Dark" — терракотовый акцент #d97757.
#
# ЧИСТЫЙ ФАЙЛ-ДАННЫХ (attrset), НЕ home-manager-модуль — не добавлять в
# imports! Импортируется напрямую туда, где нужны цвета:
#   - modules/home/terminal/ghostty.nix — тема ghostty (programs.ghostty.themes)
#   - modules/home/shell/fish.nix       — OSC-палитра fish (theme_anthropic)
#   - modules/home/terminal/zellij.nix  — тема zellij
#
# База — тёмный тёплый фон в духе UI Anthropic (Claude), акцент — фирменный
# терракотовый #d97757 ("Crail"). Палитра подобрана в духе UI Claude:
# тёплый тёмный фон, НО сочные насыщенные ANSI-цвета — fish красит ими
# синтаксис (cyan → параметры, yellow → строки, green → операторы), поэтому
# normal-слоты не должны быть серыми/приглушёнными.
# Менять цвета — только здесь; терминал и шелл обновятся вместе.
{
  # База
  background = "#1f1e1d";          # фон окна (тёплый почти-чёрный)
  foreground = "#e8e6e3";          # основной текст (тёплый белый)
  cursorColor = "#d97757";         # курсор — акцентный терракот
  cursorText = "#1f1e1d";          # текст под курсором — цвет фона
  selectionBackground = "#3d322c"; # выделение — тёплый серо-коричневый
  selectionForeground = "#f4f2ef";

  # Акцент
  accent = "#d97757";              # терракота (Claude)

  # ANSI 0–7 (normal): насыщенные тёплые тона — ими fish красит синтаксис
  black = "#2b2926";
  red = "#e07b5f";                 # ошибки — яркая терракота
  green = "#9cc477";               # операторы, строки — сочный шалфей
  yellow = "#eeb054";              # строки-цитаты — янтарь
  blue = "#6ea8dc";                # команды — ясный голубой
  magenta = "#d18ad0";             # ключевые слова — лиловый
  cyan = "#6fc2bd";                # параметры/редиректы — живая бирюза
  white = "#c9c5c1";

  # ANSI 8–15 (bright): ещё ярче — акценты, fish-пейджер, выделения
  brightBlack = "#7d7873";         # комментарии, автодополнение (не серый!)
  brightRed = "#d97757";           # АКЦЕНТ (Claude) — ошибки, status
  brightGreen = "#b8e08e";
  brightYellow = "#ffd07a";
  brightBlue = "#9cc4f0";
  brightMagenta = "#eab8e8";
  brightCyan = "#8fdcd6";
  brightWhite = "#f4f2ef";         # чуть ярче foreground

  # Дополнительные тона (пейджер, рамки)
  softBackground = "#2b2926";
  border = "#3d3a36";
}
