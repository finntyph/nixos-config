{ ... }:
{
  wayland.windowManager.sway.config = {
    window.commands = [
      {
        criteria = { app_id = "io.github.c0mposer.GreenSplit"; };
        command = "floating enable";
      }
    ];
  };
}
