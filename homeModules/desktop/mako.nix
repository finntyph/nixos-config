{ config, ... }:
{
  services.mako = {
    enable = true;
    settings = {
      default-timeout = 5000;
      border-radius = 8;
      # background/text/border colors come from the wallpaper theme (see ./theme)
      include = "${config.xdg.configHome}/mako/colors";
    };
  };
}
