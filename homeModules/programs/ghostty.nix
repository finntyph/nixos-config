{ ... }:
{
  programs.ghostty = {
    enable = true;
    enableZshIntegration = true;
    settings = {
      # generated from the wallpaper (see ../desktop/theme)
      theme = "matugen";
      background-opacity = "0.85";
    };
  };
}
