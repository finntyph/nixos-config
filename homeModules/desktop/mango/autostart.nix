{ config, pkgs, ... }:
{
  # Waybar and mako run as systemd user services (see ../waybar.nix, ../mako.nix)
  wayland.windowManager.mango.autostart_sh = ''
    ${pkgs.swaybg}/bin/swaybg -m fill -i ${config.stylix.image} &
    discord &
    otd-daemon &
    sni &
  '';
}
