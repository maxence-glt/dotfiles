{
  flake.modules.homeManager.kitty =
    {
      config,
      pkgs,
      ...
    }:
    {
      programs.kitty = {
        enable = true;

        font = {
          name = config.profile.appearance.fonts.monospace.family;
          size =
            if pkgs.stdenv.hostPlatform.isDarwin then
              config.profile.appearance.fonts.terminalSize.darwin
            else
              config.profile.appearance.fonts.terminalSize.linux;
        };

        settings = {
          macos_colorspace = "displayp3";

          background_opacity = "0.85";
          background_blur = 30;

          cursor_shape = "block";
          cursor_blink_interval = 0;
          cursor_stop_blinking_after = 0;

          remember_window_size = "no";
          initial_window_width = 1200;
          initial_window_height = 750;

          hide_window_decorations = "titlebar-only";

          window_border_width = "1.5pt";
          draw_minimal_borders = "yes";

          window_margin_width = 0;
          window_padding_width = 0;
          placement_strategy = "center";

          tab_bar_edge = "top";
          tab_bar_align = "left";
          tab_bar_style = "powerline";
          tab_powerline_style = "slanted";

          active_tab_font_style = "bold";
          inactive_tab_font_style = "normal";

          scrollback_lines = 5000;
          mouse_hide_wait = "-3.0";

          enable_audio_bell = "no";

          shell = "${pkgs.fish}/bin/fish";
          editor = "nvim";

          shell_integration = "no-cursor";
        };

        keybindings = {
          "f1" = "launch --cwd=current";
          "f2" = "launch --cwd=current --type=tab";
          "cmd+m" = "toggle_fullscreen";
        };
      };
    };
}
