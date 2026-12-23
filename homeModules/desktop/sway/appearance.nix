{ pkgs, ... }:
{
  wayland.windowManager.sway.config = {

    # Use Ironbar as default bar
    bars = [
      { command = "${pkgs.ironbar}/bin/ironbar"; }
    ];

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
