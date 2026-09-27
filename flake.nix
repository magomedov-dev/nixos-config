{
  description = "NixOS configuration for lucienne (flake + home-manager)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Declarative Neovim config (replaces the basic nvim module).
    nixvim = {
      url = "github:nix-community/nixvim/nixos-26.05";
      # inputs.nixpkgs.follows = "nixpkgs";
    };

    # Zen browser is not in nixpkgs; community flake (unwrapped package is
    # wrapped in modules/home/browsers/zen-browser with policies/prefs).
    zen-browser = {
      url = "github:youwen5/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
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
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };

      # Overlay exposing local packages from ./pkgs (e.g. rebuild-switch)
      # to the whole system, so home-manager modules can use them with
      # useGlobalPkgs.
      localPackages = final: prev: import ./pkgs { pkgs = final; };

      # Shared module lists reused by host and user configs.
      nixosModules = [
        ./modules/nixos
        { nixpkgs.overlays = [ localPackages ]; }
      ];
      homeModules = [
        ./modules/home
        # Nixvim HM module: exposes config.programs.nixvim for users.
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

      # Expose packages from ./pkgs for direct use (nix build .#<name>).
      packages.${system} = import ./pkgs { inherit pkgs; };
    };
}
