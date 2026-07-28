{ config, pkgs, ... }:

{
  wayland.windowManager.hyprland = {
    enable = true;
  };

  #xdg.configFile."hypr".source =
    #../hyprland;
  
  xdg.configFile."hypr/hyprland.lua".source =
    ../hyprland/hyprland.lua;

  xdg.configFile."hypr/monitors.lua".source =
    ../hyprland/monitors.lua;
 
  xdg.configFile."hypr/autostart.lua".source =
    ../hyprland/autostart.lua;

  xdg.configFile."hypr/envars.lua".source =
    ../hyprland/envars.lua;

  xdg.configFile."hypr/input.lua".source =
    ../hyprland/input.lua;

  xdg.configFile."hypr/decorations.lua".source =
    ../hyprland/decorations.lua;

  xdg.configFile."hypr/animations.lua".source =
    ../hyprland/animations.lua;

  xdg.configFile."hypr/layouts.lua".source =
    ../hyprland/layouts.lua;

  xdg.configFile."hypr/misc.lua".source =
    ../hyprland/misc.lua;

  xdg.configFile."hypr/binds.lua".source =
    ../hyprland/binds.lua;

  xdg.configFile."hypr/windowrules.lua".source =
    ../hyprland/windowrules.lua;
}
