{ config, ... }:
{
  imports = [
    ./appearance.nix
    ./autostart.nix
    ./input.nix
    ./keybinds.nix
    ./output.nix
    ./rules.nix
  ];

  wayland.windowManager.mango = {
    enable = true;
    # Wallpaper-generated border colors; sourced last so they win
    settings.source = "${config.xdg.configHome}/mango/colors.conf";
    bottomPrefixes = [ "source" ];
  };
}
