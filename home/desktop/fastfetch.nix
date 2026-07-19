{ ... }:

{
  programs.fastfetch.enable = true;

  xdg.configFile."fastfetch/config.jsonc".source =
    ../config/fastfetch/config.jsonc;

  xdg.configFile."fastfetch/marin.png".source =
    ../config/fastfetch/marin.png;
}

