{ config, ... }:

let
  colors = config.lib.stylix.colors.withHashtag;
in
{
  programs.umbriel.settings = {
    # Stylix Base16 colors, generated from the wallpaper
    colors = {
      background = colors.base00;
      text_primary = colors.base05;
      text_muted = colors.base04;
      accent_primary = colors.base0D;
      accent_secondary = colors.base0A;
      warning = colors.base09;
      error = colors.base08;

      border = {
        focused = colors.base0D;
        unfocused = colors.base02;
      };
    };
  };
}
