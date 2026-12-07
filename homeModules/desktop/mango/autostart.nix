{ ... }:
{
  # Waybar and mako run as systemd user services (see ../waybar.nix, ../mako.nix)
  wayland.windowManager.mango.autostart_sh = ''
    wallpaper --restore &
    discord &
    otd-daemon &
    sni &
  '';
}
