{ ... }:
{
  programs.waybar = {
    enable = true;
    systemd.enable = true;
    systemd.targets = [ "mango-session.target" ];

    settings.mainBar = {
      layer = "top";
      position = "top";
      spacing = 6;

      modules-left = [
        "custom/logo"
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
        format = "{icon}";
        format-icons = {
          active = "";
          default = "";
        };
        hide-empty = true;
        on-click = "activate";
        on-click-right = "deactivate";
        sort-by-id = true;
      };
      clock.format = "{:%I:%M %p}";
      mpris = {
        format = "{player_icon} {dynamic}";
        max-length = 40;
      };
      pulseaudio = {
        format = "{icon} {volume}%";
        format-muted = " {volume}%";
        format-icons = { default = [ " " " " " " ]; };
        scroll-step = 5;
        max-volume = 100;
      };
      "custom/logo" = {
        format = " MangoWM";
        tooltip = false;
        tooltip-format = "App launcher";
        on-click = "pkill fuzzel || fuzzel";
        on-click-right = "ghostty";
      };
      "custom/power" = {
        format = "⏻ ";
        tooltip = false;
        menu = "on-click";
        menu-actions = {
          shutdown = "shutdown";
          reboot = "reboot";
          suspend = "suspend";
        };
      };
      tray = {
        spacing = 5;
        icon-size = 20;
        show-passive-items = true;
        reverse-direction = false;
        smooth-scrolling-threshold = 1.0;
      };
    };
  };
}
