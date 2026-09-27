{
  lsp = {

    ruff = {
      binary = {
        path_lookup = true;
      };
      settings = {
        organizeImports = true;
        fixAll = true;
      };
    };

    ty = {
      binary = {
        path_lookup = true;
      };
    };

    rust-analyzer = {
      binary = {
        path_lookup = true;
      };
      settings = {
        cargo = {
          allFeatures = true;
        };
        checkOnSave = true;
      };
    };

    nixd = {
      binary = {
        path_lookup = true;
      };
      initialization_options = {
        formatting = {
          command = [ "nixfmt" ];
        };
      };
    };
  };

  clangd = {
    binary = {
      path_lookup = true;
    };
    settings = {
      clangd = {
        fallbackFlags = [ "-std=c++23" ];
      };
    };
  };

}
