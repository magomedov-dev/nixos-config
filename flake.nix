# Точка входа flake: NixOS-конфигурация хоста lucienne + home-manager.
#
# Что здесь определено:
#   - inputs: nixpkgs (nixos-26.05), home-manager, nixvim, zen-browser,
#     llm-agents (AI-агенты для кодинга);
#   - nixosConfigurations.lucienne: система + пользователь magomedov;
#   - packages.<system>: локальные пакеты из ./pkgs (nix build .#<имя>).
#
# Обновление: команда `rebuild` (pkgs/rebuild-switch) делает
# `nix flake update` и `nixos-rebuild switch`, поэтому все inputs, включая
# llm-agents, двигаются вперёд при каждом rebuild. Обновить только агентов:
#   nix flake update llm-agents && sudo nixos-rebuild switch --flake .#lucienne
{
  description = "NixOS configuration for lucienne (flake + home-manager)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Декларативный конфиг Neovim (заменяет базовый модуль nvim).
    # follows НАМЕРЕННО выключен: при programs.nixvim.nixpkgs.useGlobalPackages
    # = true собственный nixpkgs nixvim не инстанцируется (см. neovim.nix),
    # а лишний follows вызывает предупреждение при каждой сборке.
    nixvim = {
      url = "github:nix-community/nixvim/nixos-26.05";
      # inputs.nixpkgs.follows = "nixpkgs";
    };

    # Zen browser отсутствует в nixpkgs; используется community-flake
    # (unwrapped-пакет оборачивается в modules/home/browsers/zen-browser
    # с policies/prefs).
    zen-browser = {
      url = "github:youwen5/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # AI-агенты для кодинга: claude-code, codex, opencode, pi, freebuff
    # (подключаются в modules/home/cli/ai-agents.nix). Пакеты обновляются
    # upstream ежедневно через CI и попадают в бинарный кэш numtide
    # (кэш настраивается в modules/nixos/nix-settings.nix).
    #
    # Второе исключение из правила «новые inputs всегда с follows»
    # (первое — nixvim). Причина: flake собирается и тестируется только на
    # своём nixpkgs-unstable. На стабильной ветке (nixos-26.05) сборки со
    # временем ломаются, а без follows кэш numtide срабатывает и пакеты не
    # компилируются локально. Цена — второй nixpkgs в flake.lock и чуть
    # более долгий `nix flake update`.
    llm-agents.url = "github:numtide/llm-agents.nix";
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      nixvim,
      zen-browser,
      ...
    }@inputs:
    # llm-agents намеренно не перечислен в аргументах выше: он доступен
    # через `inputs` (…@inputs) и передаётся home-модулям через
    # extraSpecialArgs (см. ниже), где его использует cli/ai-agents.nix.
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };

      # Оверлей, публикующий локальные пакеты из ./pkgs (например,
      # rebuild-switch) для всей системы, чтобы home-модули могли
      # использовать их при useGlobalPkgs.
      localPackages = final: prev: import ./pkgs { pkgs = final; };

      # Общие списки модулей, переиспользуемые хостом и пользователями.
      nixosModules = [
        ./modules/nixos
        { nixpkgs.overlays = [ localPackages ]; }
      ];
      homeModules = [
        ./modules/home
        # HM-модуль nixvim: даёт config.programs.nixvim для пользователей.
        nixvim.homeModules.nixvim
      ];
    in
    {
      nixosConfigurations.lucienne = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = nixosModules ++ [
          ./hosts/lucienne
          ./overlays

          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            # self и inputs доступны во всех home-модулях как аргументы
            # (например, `{ inputs, pkgs, ... }:` в cli/ai-agents.nix).
            home-manager.extraSpecialArgs = { inherit self inputs; };
            home-manager.users.magomedov = {
              imports = [
                ./users/magomedov
              ]
              ++ homeModules;
            };
            home-manager.backupFileExtension = "backup";
          }
        ];
      };

      # Локальные пакеты из ./pkgs для прямого использования
      # (nix build .#<имя>).
      packages.${system} = import ./pkgs { inherit pkgs; };
    };
}
