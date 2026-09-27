# Nix daemon settings.
{ ... }:

{
  nix = {
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      auto-optimise-store = true;
      # 6 cores / 12 threads on the 5500U
      cores = 0;
      max-jobs = "auto";
    };

    # Weekly GC + store optimisation keeps the 256GB SSD from filling up.
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 14d";
    };
    optimise.automatic = true;
  };
}
