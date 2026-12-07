{ config, ... }:
{
  programs.osu-stable = {
    enable = true;
    environment.WINE_ENABLE_ABS_TABLET_HACK = "2";
    offsetCalculator.enable = true;
    location = "${config.home.homeDirectory}/media";
  };
}
