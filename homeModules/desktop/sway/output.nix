{ ... }:
{
  # Mango positions can't be negative, so DP-2 sits at x=0 and DP-1 to its right
  wayland.windowManager.sway.config.output = {
    DP-2 = {
      mode = "2560x1440@165Hz";
      pos = "0 0";
    };
    DP-1 = {
      mode = "2560x1440@240Hz";
      pos = "2560 0";
    };
  };
}
