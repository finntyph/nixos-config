{ ... }:
{
  imports = [
    ./appearance.nix
    ./autostart.nix
    ./input.nix
    ./keybinds.nix
    ./output.nix
    ./rules.nix
  ];

  wayland.windowManager.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
    checkConfig = false;
    
    systemd.enable = true;
    xwayland = true;
  };
}
