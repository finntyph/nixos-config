{ ... }:
{
  wayland.windowManager.sway.config = {
    input = {
      "type:pointer" = {
        accel_profile = "flat";
        pointer_accel = "-0.4";
      };
      "type:tablet_pool" = {
        map_to_output = "DP-1";
      };
    };
  };
}
