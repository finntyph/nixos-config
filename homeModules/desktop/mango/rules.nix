{ ... }:
{
  wayland.windowManager.mango.settings.window_rule = [
    "is_floating:1,title:^(Picture-in-Picture|Picture in picture)$"
    "is_floating:1,app_id:^io.github.c0mposer.GreenSplit$"
    "is_floating:1,app_id:^.poptracker-wrapped$"
  ];
}
