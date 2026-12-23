{ pkgs, config, ... }:
{
  # Waybar and mako run as systemd user services (see ../waybar.nix, ../mako.nix)
  wayland.windowManager.sway.config = {
    startup = [
      { command = "swaymsg focus output DP-1"; }
      { command = "discord"; }
      { command = "sni"; }
      { command = "${pkgs.swaybg}/bin/swaybg -m fill -i ${config.stylix.image}"; }
    ];
  };
}
