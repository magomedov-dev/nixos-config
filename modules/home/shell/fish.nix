# Fish shell + modern CLI-заменители (eza, zoxide, fzf).
#
# Состав модуля:
#   - сам fish (programs.fish): приветствие, тема Anthropic Dark, алиасы;
#   - eza  — замена ls (иконки, git-статус);
#   - zoxide — умный cd (команда `z`, запоминает частые директории);
#   - fzf  — нечёткий поиск (Ctrl+R по истории, Ctrl+T по файлам);
#   - функция theme_anthropic — палитра терминала в Anthropic Dark через
#     OSC-последовательности (зеркало ghostty-темы).
#
# Порядок загрузки конфига fish (важно понимать при отладке):
#   1. /etc/fish/config.fish          — системный (пустой)
#   2. conf.d/*.fish                  — авто-сниппеты (HM, интеграции)
#   3. config.fish:
#        shellInit            → всегда (и в -c, и в интерактиве)
#        loginShellInit       → только login-сессии (ghostty, TTY, SSH)
#        interactiveShellInit → только интерактивные сессии (промпт, тема)
#
# Пересборка: rebuild-switch; fish подхватывает изменения при новом окне
# терминала (exec fish не нужен — конфиг читается каждым процессом заново).
{ config, lib, pkgs, ... }:

let
  # Единая тема (см. файл — править цвета только там):
  theme = import ../theme/anthropic-dark.nix;
  # "#rrggbb" -> "rr/gg/bb" — формат цвета в OSC-последовательностях
  osc =
    c:
    let
      m = lib.strings.match "#(..)(..)(..)" c; # [ "rr" "gg" "bb" ]
    in
    lib.concatStringsSep "/" m;
  ansiNames = [
    "black" "red" "green" "yellow" "blue" "magenta" "cyan" "white"
    "brightBlack" "brightRed" "brightGreen" "brightYellow"
    "brightBlue" "brightMagenta" "brightCyan" "brightWhite"
  ];
  ansiLines = lib.imap1
    (i: name: "      __anthropic_color ${toString (i - 1)}  ${osc theme.${name}}")
    ansiNames;
in
{
  programs.fish = {
    enable = true;

    # ------------------------------------------------------------------
    # Код в shellInit — выполняется В ЛЮБОЙ сессии.
    # ------------------------------------------------------------------
    # zoxide: `z foo` — переход в недавно посещённую директорию с "foo".
    # --cmd z переименовывает команду в `z` (дефолт `zoxide`); алиас
    # cd=z ниже превращает `cd` в `z`. Сменить имя: --cmd cd (тогда
    # алиас cd=z в shellAliases нужно убрать).
    #
    # fzf: подключает Ctrl+R (история), Ctrl+T (файлы), Alt+C (cd по
    # fzf). Скрипт печатает fish-функции; без него бинды не работают.
    shellInit = ''
      zoxide init fish | source
      fzf --fish | source
    '';

    # ------------------------------------------------------------------
    # Код в interactiveShellInit — только в интерактивных сессиях
    # (там, где есть промпт). Не выполняется в скриптах и `fish -c`.
    # ------------------------------------------------------------------
    interactiveShellInit = ''
      # Без этого fish печатает "Welcome to fish..." при каждом старте.
      # Альтернатива: set -U fish_greeting (universal), но тогда настройка
      # нелокальна для машины — держим здесь.
      set -g fish_greeting

      # ----------------------------------------------------------------
      # Тема: Anthropic Dark (акцент #d97757 — терракота Claude).
      # Источник цветов: modules/home/theme/anthropic-dark.nix — ТОТ ЖЕ,
      # что у ghostty. Функция шлёт OSC 4/10/11 и перезаписывает палитру
      # терминала; в ghostty она уже совпадает с его темой (no-op), а в
      # других терминалах наводит те же цвета. Подсветка синтаксиса fish
      # использует стандартные имена цветов (yellow, brred, ...) и
      # автоматически становится "антропиковской".
      #
      # Варианты вызова:
      #   theme_anthropic        ← сейчас (dark)
      #   theme_anthropic light  ← светлая вариация
      # ----------------------------------------------------------------
      theme_anthropic
    '';

    # ------------------------------------------------------------------
    # Алиасы (раскрываются в функции fish, видны в `type ls`).
    # ------------------------------------------------------------------
    shellAliases = {
      # eza — современный ls. Полезные флаги для расширения:
      #   -a  скрытые файлы; -T уровень дерева; --sort=size|age;
      #   --icons=always всегда иконки (сейчас auto — только в tty)
      ls = "eza --icons";
      ll = "eza --icons -l --git";
      la = "eza --icons -la --git";
      tree = "eza --icons --tree";
      # zoxide перехватывает cd (см. shellInit выше). Вернуть обычный cd:
      # удалить эту строку и `zoxide init fish` не трогать (останется `z`).
      cd = "z";
    };

    # Плагины fisher не используем — всё нативно через programs.*.
    # Если понадобятся: programs.fish.plugins + fisher в packages.
    plugins = [
    ];
  };

  # ----------------------------------------------------------------------
  # eza (ls-замена). Опции уровня "всегда", алиасы выше — для интерактива.
  # ----------------------------------------------------------------------
  programs.eza = {
    enable = true;
    icons = "auto"; # auto | always | never
    git = true;     # колонка git-статуса в -l
  };

  # ----------------------------------------------------------------------
  # zoxide (умный cd). База хранится в ~/.local/share/zoxide.
  # ----------------------------------------------------------------------
  programs.zoxide = {
    enable = true;
    options = [ "--cmd z" ]; # команда называется `z`; альтернативы: cd, zi
  };

  # ----------------------------------------------------------------------
  # fzf (нечёткий поиск). Интерфейс подключён в shellInit.
  # ----------------------------------------------------------------------
  programs.fzf = {
    enable = true;
    enableFishIntegration = true;
  };

  # Modern core utils available in PATH
  home.packages = with pkgs; [
    eza
  ];
  # (eza/zoxide/fzf as programs.* provide their own packages)

  # ----------------------------------------------------------------------
  # Функция theme_anthropic — зеркалит тему ghostty "AnthropicDark".
  #
  # Источник цветов: modules/home/theme/anthropic-dark.nix (единый для
  # терминала и fish — при смене темы править только его).
  #
  # Что делает: печатает OSC-последовательности — терминал (ghostty
  # и любые xterm-совместимые) перезаписывает СВОЮ палитру:
  #   OSC 4  — слоты 0..15 (ANSI-палитра)
  #   OSC 10 — цвет обычного текста (foreground)
  #   OSC 11 — цвет фона (background)
  # После этого все fish-переменные fish_color_* со СТАНДАРТНЫМИ именами
  # цветов (yellow, brred, cyan...) выглядят в Anthropic-палитре.
  #
  # Как задать свои цвета: перекройте отдельные fish_color_* ПОСЛЕ вызова
  # theme_anthropic в interactiveShellInit, например:
  #   theme_anthropic
  #   set -g fish_color_command magenta   # свой цвет для команд
  #
  # Проверка палитры: printf '\e]4;9;?\a' — терминал ответит цветом слота 9
  # (должен вернуть d97757 — акцент).
  # ------------------------------------------------------------------
  programs.fish.functions.theme_anthropic = {
    # --- цвета из modules/home/theme/anthropic-dark.nix (единый источник) ---
    # База: фон/текст/акцент подставляются из файла темы; слот 9 (bright red)
    # = акцент #d97757 (терракота Claude).
    body =
      "set -l bg ${osc theme.background}\n" +
      "set -l fg ${osc theme.foreground}\n" +
      "\n" +
      "# Фон и текст (OSC 11 / OSC 10)\n" +
      "command printf \"\\033]11;rgb:$bg\\007\"\n" +
      "command printf \"\\033]10;rgb:$fg\\007\"\n" +
      "\n" +
      "# ANSI 0-15 (OSC 4); 9 — bright red = акцент ${theme.accent}\n" +
      lib.concatStringsSep "\n" ansiLines + "\n";
  };

  # Хелпер: один слот палитры (OSC 4;N;rgb:RR/GG/BB)
  programs.fish.functions.__anthropic_color = {
    body = ''
      command printf "\033]4;$argv[1];rgb:$argv[2]\007"
    '';
  };
}
