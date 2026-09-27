{
  languages = {

    Python = {
      format_on_save = "on";
      formatter = {
        external = {
          command = "ruff";
          arguments = [
            "format"
            "--stdin-filename"
            "{buffer_path}"
          ];
        };
      };
      language_servers = [
        "ruff"
        "ty"
      ];
    };

    Rust = {
      format_on_save = "on";
      formatter = {
        external = {
          command = "rustfmt";
          arguments = [
            "--emit"
            "stdout"
          ];
        };
      };
      language_servers = [ "rust-analyzer" ];
    };

    Nix = {
      format_on_save = "on";
      formatter = {
        external = {
          command = "nixfmt";
        };
      };
      language_servers = [
        "nixd"
        "!nil"
      ];
    };

    C = {
      format_on_save = "on";
      formatter = {
        external = {
          command = "clang-format";
        };
      };
      language_servers = [ "clangd" ];
    };

    "C++" = {
      format_on_save = "on";
      formatter = {
        external = {
          command = "clang-format";
        };
      };
      language_servers = [ "clangd" ];
    };
  };

}
