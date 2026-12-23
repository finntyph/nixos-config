{ ... }:
{
  programs.ironbar.config = {
    hot_reload = true;

    position = "top";
    height = 24;

    start = [
      {
        type = "workspaces";
        favorites = [ "1" "2" "3" "4" "5" "6" "7" "8" "9" ];
      }
      {
        type = "bindmode";
        truncate = "start";
      }
      {
        type = "focused";
        show_icon = false;
        truncate = "end";
      }
    ];

    center = [  ];

    end = [
      {
        type = "tray";
        direction = "horizontal";
      }
      {
        type = "sys_info";
        format = [
          "CPU: {cpu_percent}%"
          "RAM: {memory_used}/{memory_total}"
        ];
      }
      {
        type = "volume";
        format = "{percentage}%";

        icons.volume = "V";
        icons.muted = "M";

        icons.mic = "M";

        on_click_right = "/home/aaron/.scripts/audio-switch";
      }
      {
        type = "clock";
        format = "%d-%m %H:%M:%S";
      }
    ];
  };
}
