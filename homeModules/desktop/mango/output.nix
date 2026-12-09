{ ... }:
{
  # Mango positions can't be negative, so DP-2 sits at x=0 and DP-1 to its right
  wayland.windowManager.mango.settings.monitor_rule = [
    "name:DP-2,width:2560,height:1440,refresh:165,x:0,y:0"
    "name:DP-1,width:2560,height:1440,refresh:240,x:2560,y:0,primary:1"
  ];
}
