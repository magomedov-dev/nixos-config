# nixos-config

[![NixOS 26.05](https://img.shields.io/badge/NixOS-26.05-5277C3?logo=nixos&logoColor=white)](flake.nix)
[![GNOME 50](https://img.shields.io/badge/GNOME-50%20%C2%B7%20Wayland-4A86CF?logo=gnome&logoColor=white)](modules/home/desktop/gnome)
[![flake + home-manager](https://img.shields.io/badge/flake-home--manager-5277C3)](flake.nix)
[![License: MIT](https://img.shields.io/badge/license-MIT-green)](LICENSE)

Декларативная конфигурация NixOS для ноутбука **HP 15s-eq2135ur** (хост `lucienne`, пользователь `magomedov`): flake + home-manager, рабочий стол GNOME (strict Wayland-only).

## Стек

- **NixOS 26.05** + flake + home-manager (release-26.05, `useGlobalPkgs`)
- **GNOME 50** Wayland-only: GDM, X11-сессии нет (`services.xserver.enable = false`, `programs.xwayland.enable = false`); Electron-приложения форсируются на Wayland через `NIXOS_OZONE_WL=1`
- **Редакторы**: Zed (основной) + Neovim через nixvim (он же системный `EDITOR`)
- **Терминал**: Ghostty + fish + zellij + yazi
- **AI-агенты**: opencode, freebuff, pi, dsh (DeepSeek Harness) — вход `llm-agents` (numtide), версии двигает `nix flake update`
- **Браузер**: Zen (повседневный) + Google Chrome (Google-сервисы)
- **Единая тема** [gruvbox-material-hard](modules/home/theme/) для терминала, шелла, файл-менеджера и редакторов

## Тема

Палитра `gruvbox-material-hard` (dark, material) задаётся одним файлом [modules/home/theme/gruvbox-material-hard.nix](modules/home/theme/gruvbox-material-hard.nix) и раскладывается во все потребители:

| Роль | Цвет |
|---|---|
| `bg0` | `#1d2021` |
| `fg0` | `#d4be98` |
| `red` | `#ea6962` |
| `orange` | `#e78a4e` |
| `yellow` | `#d8a657` |
| `green` | `#a9b665` |
| `aqua` | `#89b482` |
| `blue` | `#7daea3` |
| `purple` | `#d3869b` |

Для новой темы есть [TEMPLATE.nix](modules/home/theme/TEMPLATE.nix): скопировать, заполнить цвета, подключить потребителей (ghostty, fish, zellij, yazi, nixvim, Zed).

## Структура

```
flake.nix                 — входная точка: inputs и nixosConfigurations.lucienne
hosts/lucienne/           — хост-специфика: hostname, учётка, железо
modules/nixos/            — системные модули (boot, сеть, аудио, GNOME, docker, ...)
modules/home/             — пользовательское окружение (fish, терминалы, редакторы,
                            AI-агенты, GNOME dconf)
modules/home/theme/       — файлы тем (gruvbox-material-hard + шаблон для новых)
users/magomedov/          — пользователь: home, git-идентичность, аватар
pkgs/                     — локальные пакеты (rebuild-switch)
overlays/                 — nixpkgs-овереи
assets/                   — обои и аватар
```

Один модуль отвечает за одну вещь; комментарии в модулях объясняют **почему**, а не что.

## Использование

```bash
# Пересобрать и применить систему
sudo nixos-rebuild switch --flake .#lucienne

# Собрать без применения
nix build .#nixosConfigurations.lucienne.config.system.build.toplevel

# Обновить lock-файл + switch (локальная команда)
rebuild

# Обновить только AI-агенты (вход llm-agents)
nix flake update llm-agents && sudo nixos-rebuild switch --flake .#lucienne

# Собрать локальный пакет
nix build .#<имя>
```

Первый переезд со старого `configuration.nix`:

```bash
sudo nixos-rebuild switch --flake /путь/к/repo#lucienne
```

## Ключевые решения

- **Wayland-only**: `services.xserver.enable = false` + `programs.xwayland.enable = false`; `NIXOS_OZONE_WL=1` для Electron/Chromium (Chrome, VS Code и т.п.)
- **Питание**: power-profiles-daemon (TLP выключен — конфликтует с GNOME), zram-swap вместо раздела
- **Безопасность**: sudo только для wheel (`execWheelOnly`), NOPASSWD только на `nixos-rebuild`; SSH-агент — gcr-ssh-agent (GNOME), gpg-agent — только подпись коммитов
- **Сеть**: NetworkManager + iwd-бэкенд, файрвол включён, ничего не открыто (sshd не включён)
- **GNOME**: дефолтные приложения урезаны через `environment.gnome.excludePackages`, а не отключением core-apps — системные хуки (порталы и т.п.) остаются целыми
- **Раскладка**: Alt+Shift (шорткат GNOME, попап-переключатель) и Caps Lock (XKB, напрямую); состав и **порядок** `grp:`-опционов в `xkb-options` значим — mutter берёт только первый, поэтому `grp:caps_toggle` стоит первым (иначе Caps работает только вместе с Alt)
- **AI-агенты**: вход `llm-agents` (numtide) намеренно без `nixpkgs.follows` — второе исключение после nixvim; пакеты собираются на своём nixpkgs-unstable и берутся из бинарного кэша numtide (см. [knowledge.md](knowledge.md))

Подробности, нюансы и грабли 26.05 — в [knowledge.md](knowledge.md).

## Лицензия

[MIT](LICENSE) © magomedov-dev
