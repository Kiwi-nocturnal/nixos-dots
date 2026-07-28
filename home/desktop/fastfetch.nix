{ ... }:

{
  programs.fastfetch.enable = true;

  xdg.configFile."fastfetch/config.jsonc".source =
    ../config/fastfetch/config.jsonc;

  xdg.configFile."fastfetch/marin.png".source =
    ../config/fastfetch/marin.png;

  xdg.configFile."fastfetch/miku1.png".source =
    ../config/fastfetch/miku1.png;

  xdg.configFile."fastfetch/miku2.png".source =
    ../config/fastfetch/miku2.png;
}

