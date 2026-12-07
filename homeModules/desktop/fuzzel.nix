{ config, ... }:
{
  programs.fuzzel = {
    enable = true;
    settings.main = {
      width = 40;
      terminal = "ghostty -e";
      # [colors] come from the wallpaper theme (see ./theme)
      include = "${config.xdg.configHome}/fuzzel/colors.ini";
    };
  };
}
