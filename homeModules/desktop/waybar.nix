{ ... }:
{
  programs.waybar = {
    enable = true;
    systemd.enable = true;
    systemd.targets = [ "mango-session.target" ];

    settings.mainBar = {
      layer = "top";
      position = "top";
      height = 34;

      modules-left = [
        "mango/workspaces"
        "mpris"
      ];
      modules-center = [ "clock" ];
      modules-right = [
        "tray"
        "pulseaudio"
        "custom/power"
      ];

      "mango/workspaces" = {
        disable-scroll = true;
        hide-empty = true;
        on-click = "activate";
        all-outputs = true;
      };
      clock.format = "{:%I:%M %p}";
      mpris = {
        format = "{player_icon} {dynamic}";
        max-length = 40;
      };
      pulseaudio = {
        format = "{volume}%";
        format-muted = " {volume}%";
        scroll-step = 5;
        max-volume = 100;
      };
      "custom/power" = {
        format = "⏻ ";
        tooltip = false;
        menu = "on-click";
        menu-actions = {
          shutdown = "shutdown";
          reboot = "reboot";
          suspend = "suspend";
          hibernate = "hibernate";
        };
      };
      tray = {
        spacing = 5;
      };
    };
  };
}
