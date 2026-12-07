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

    # colors.css is generated from the wallpaper (see ./theme)
    style = ''
      @import "colors.css";

      * {
        font-family: Noto Sans;
        font-size: 13px;
        border: none;
        border-radius: 0;
      }
      window#waybar {
        background: alpha(@surface, 0.85);
        color: @on_surface;
      }
      #tags button {
        padding: 0 8px;
        color: @outline;
      }
      #tags button.occupied {
        color: @on_surface;
      }
      #tags button.focused {
        color: @on_primary;
        background: @primary;
      }
      #mpris, #pulseaudio, #tray {
        padding: 0 8px;
      }
    '';
  };
}
