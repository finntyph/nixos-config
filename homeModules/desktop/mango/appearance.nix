{ config, ... }:
let
  c = config.lib.stylix.colors;
in
{
  wayland.windowManager.mango.settings = {
    blur = 1;
    blur_params = {
      radius = 3;
      num_passes = 2;
    };
    border_color = "0x${c.base03}ff";
    focus_color = "0x${c.base0D}ff";
    urgent_color = "0x${c.base08}ff";
    root_color = "0x${c.base00}ff";
  };
}
