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

  wayland.windowManager.mango.enable = true;
}
