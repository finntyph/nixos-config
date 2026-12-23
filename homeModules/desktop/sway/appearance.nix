{ ... }:
{
  wayland.windowManager.sway.config = {

    bars = [ ];

    # Remove titlebar
    window = {
      border = 2;
      titlebar = false;
    };
    floating = {
      border = 2;
      titlebar = false;
    };
  };
}
