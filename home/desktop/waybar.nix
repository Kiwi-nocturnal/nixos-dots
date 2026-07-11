{ pkgs, ... }:

{
  programs.waybar.enable = true;

  xdg.configFile."waybar/config.jsonc".source =
    ../config/waybar/config.jsonc;

  xdg.configFile."waybar/style.css".source =
    ../config/waybar/style.css;

  xdg.configFile."waybar/colors/catpuccin-mocha.css".source =
    ../config/waybar/colors/catpuccin-mocha.css;
}

