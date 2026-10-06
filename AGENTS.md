# Project knowledge

This file gives Freebuff context about your project: goals, commands, conventions, and gotchas.
Long-form docs: [knowledge.md](knowledge.md) (repo map + gotchas, English) and [README.md](README.md) (overview + usage, Russian).

## Quickstart
- Setup: declarative NixOS + home-manager flake for host `lucienne`, user `magomedov`. Switch: `sudo nixos-rebuild switch --flake .#lucienne`; local `rebuild` command = `nix flake update` + switch.
- Dev: system behaviour → `modules/nixos/`, user environment (dotfiles, GNOME dconf, editors) → `modules/home/`. Every directory has a `default.nix` and is registered in its parent's `imports`.
- Test: `nix build .#nixosConfigurations.lucienne.config.system.build.toplevel` (build without switching), `nix eval .#nixosConfigurations.lucienne.config.<option>` (single option), `nixfmt <file>` (there is no `formatter` flake output, so `nix fmt` fails).

## Architecture
- Key directories: `flake.nix` (inputs + `nixosConfigurations.lucienne` + `packages.<system>`), `hosts/lucienne/` (host + real hardware config), `users/magomedov/` (user identity, per-host git), `modules/nixos/` (systemd, kernel, GNOME, locale), `modules/home/` (fish/ghostty/zellij/zed/nixvim, browsers, GNOME dconf, `cli/ai-agents.nix`), `modules/home/theme/` (colour themes — plain data files), `pkgs/` (local packages: `rebuild-switch`), `knowledge.md` (detailed reference).
- Data flow: home-manager runs as a NixOS module (`useGlobalPkgs`/`useUserPackages`); `self` and `inputs` reach every home module through `extraSpecialArgs` (e.g. `inputs.llm-agents` in `modules/home/cli/ai-agents.nix`). GNOME reads its real settings from dconf modules — `services.xserver.xkb` is only a declaration.

## Conventions
- Formatting/linting: `nixfmt` on every touched Nix file (RFC style); `knowledge.md` stays English, module comments are Russian.
- Patterns to follow: one module = one concern; comments explain *why*, not *what*; pin defaults that matter explicitly (`mkDefault`, explicit bundle lists) instead of trusting nixpkgs; point at the sibling module that owns the other half of a setting.
- Things to avoid: never hand-edit `flake.lock`; don't add a flake input without `inputs.nixpkgs.follows` (deliberate exceptions: nixvim and llm-agents, commented in flake.nix); never put data files (`modules/home/theme/*`, zed `languages.nix`/`lsp.nix`/`themes.nix`) into module `imports`; don't bump `system.stateVersion`/`home.stateVersion`; before claiming a GNOME/XKB setting works, check the Gotchas in knowledge.md (mutter reads only the first `grp:` xkb option, shell keybindings shadow wm keybindings, UI-written dconf desyncs from the repo).
