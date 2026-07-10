{...}:

{
  programs.kitty = {
    enable = true;
    
    font = {
      name = "JetBrainsMono Nerd Font";
      size = 12;
    };

    themeFile = "Catppuccin-Mocha";

    settings = {

      # Window Layout
      confirm_os_window_close = 0;
      window_padding_width = 10;
      hide_window_decorations = true;
      
      # Audio Bell (hell nahh)
      enable_audio_bell = false;
      
      # Text Cursor
      cursor_trail = 1;
      cursor_trail_decay = "0.1 0.4";
      cursor_trail_start_threshold = 2;

      # Mouse
      scrollbar_handle_opacity = 0.2;

      # Color Scheme
      background_opacity = 0.8;
      background_blur = 20;
    };
  };
}
