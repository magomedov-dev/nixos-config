# Тема "Gruvbox Dark" (morhetz/gruvbox, dark, medium contrast).
#
# ЕДИНСТВЕННЫЙ источник цветов для терминала, шелла и редакторов — править
# цвета только здесь. Файл-данных (attrset), НЕ home-manager-модуль — не
# добавлять в imports! Потребители импортируют его напрямую:
#   - modules/home/terminal/ghostty.nix   — тема ghostty
#   - modules/home/shell/fish.nix         — OSC-палитра fish (theme_gruvbox)
#   - modules/home/terminal/zellij.nix    — тема zellij
#   - modules/home/terminal/yazi.nix      — тема yazi (programs.yazi.theme)
#   - modules/home/editor/neovim.nix      — colorschemes.gruvbox (nixvim)
#   - modules/home/editor/zed/themes.nix  — Zed-тема (builder themeZed)
#
# Источник палитры: morhetz/gruvbox (colors/gruvbox.vim, dark, дефолтный
# medium contrast: s:bg0 = dark0 #282828):
#   bg0 #282828, bg1 #3c3836, bg2 #504945, bg3 #665c54, bg4 #7c6f64;
#   fg0 #fbf1c7, fg1 #ebdbb2, fg2 #d5c4a1, fg3 #bdae93, fg4 #a89984;
#   gray #928374;
#   bright: red #fb4934, green #b8bb26, yellow #fabd2f, blue #83a598,
#   purple #d3869b, aqua #8ec07c, orange #fe8019;
#   neutral: red #cc241d, green #98971a, yellow #d79921, blue #458588,
#   purple #b16286, aqua #689d6a, orange #d65d0e.
# Терминальные слоты 0–15 — как их красит сам colorscheme
# (g:terminal_color_* в colors/gruvbox.vim): 0 = bg0, 8 = gray,
# 1–6 = neutral, 9–14 = bright, 7 = fg4, 15 = fg1.
#
# Синтаксическая раскраска (для Zed): keyword/statement → red, operator → fg1
# (Normal), type → yellow, special/storageclass → orange, function → green
# bold, string → green, constant/number/boolean → purple, preproc → aqua,
# identifier → blue, comment → gray, title/directory → green bold.
#
# Завести другую тему — по шаблону modules/home/theme/TEMPLATE.nix.
{
  # --- База ---
  background = "#282828"; # bg0 (dark0, medium contrast)
  foreground = "#ebdbb2"; # fg1 — основной текст схемы
  cursorColor = "#ebdbb2"; # Cursor = inverse (fg на bg)
  cursorText = "#282828"; # bg0
  selectionBackground = "#665c54"; # Visual = bg3
  selectionForeground = "#ebdbb2"; # fg1

  # --- Акцент ---
  accent = "#fabd2f"; # bright yellow — фирменный жёлтый темы
  accentText = "#282828"; # bg0 — текст на фоне accent

  # --- ANSI 0–7 (normal); как g:terminal_color_0..7 в colors/gruvbox.vim ---
  black = "#282828"; # bg0
  red = "#cc241d"; # neutral red
  green = "#98971a"; # neutral green
  yellow = "#d79921"; # neutral yellow
  blue = "#458588"; # neutral blue
  magenta = "#b16286"; # neutral purple
  cyan = "#689d6a"; # neutral aqua
  white = "#a89984"; # fg4 (light4)

  # --- ANSI 8–15 (bright); как g:terminal_color_8..15 ---
  brightBlack = "#928374"; # gray
  brightRed = "#fb4934"; # bright red
  brightGreen = "#b8bb26"; # bright green
  brightYellow = "#fabd2f"; # bright yellow
  brightBlue = "#83a598"; # bright blue
  brightMagenta = "#d3869b"; # bright purple
  brightCyan = "#8ec07c"; # bright aqua
  brightWhite = "#ebdbb2"; # fg1 (light1)

  # --- Допы ---
  softBackground = "#3c3836"; # bg1 — statusline/панели
  border = "#665c54"; # bg3 — активные рамки
  borderDim = "#504945"; # bg2 — приглушённые рамки
  orange = "#fe8019"; # bright orange (9-й цвет gruvbox)
  purple = "#d3869b"; # bright purple (5-й цвет)
  blueDim = "#458588"; # neutral blue (ссылки, вторичный)
}
