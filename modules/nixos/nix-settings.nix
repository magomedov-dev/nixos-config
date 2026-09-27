# Настройки демона Nix.
#
# cores=0 и max-jobs="auto" — использовать все 12 потоков 5500U.
# auto-optimise-store + optimise.automatic — жёсткие ссылки вместо
# дублей в store. Weekly GC старше 14 дней держит 256GB SSD от переполнения.
{ ... }:

{
  nix = {
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      auto-optimise-store = true;
      cores = 0;
      max-jobs = "auto";
    };

    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 14d";
    };
    optimise.automatic = true;
  };
}
