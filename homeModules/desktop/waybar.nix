{ ... }:
{
  programs.waybar = {
    enable = true;
    systemd.enable = true;
    systemd.targets = [ "umbriel-session.target" ];

    settings.mainBar = {
      layer = "top";
      position = "top";
      spacing = 6;

      modules-left = [
        "custom/logo"
        "ext/workspaces"
        "mpris"
      ];
      modules-center = [ "clock" ];
      modules-right = [
        "tray"
        "pulseaudio"
        "custom/power"
      ];

      "ext/workspaces" = {
        format = "{icon}";
        format-icons = {
          active = "";
          default = "";
        };
        on-click = "activate";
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
        format = " Umbriel";
        tooltip = false;
        tooltip-format = "App launcher";
        on-click = "pkill fuzzel || fuzzel";
        on-click-right = "ghostty";
      };
      "custom/power" = {
        format = "⏻ ";
        tooltip = false;
        on-click = "printf 'suspend\nreboot\npoweroff' | fuzzel --dmenu | xargs -r systemctl";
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
