{ ... }:
{
  wayland.windowManager.mango.settings = {
    numlock_on = 1;

    mouse_accel_profile = 1; # flat
    mouse_accel_speed = -0.4;

    device_rule = [ "type:tablet,map_focus_monitor:1" ];
  };
}
