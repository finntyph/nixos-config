{ inputs, ... }:
{
  imports = [
    inputs.ironbar.homeManagerModules.default
    ./style.nix
    ./config.nix
  ];

  programs.ironbar = {
    enable = true;
    systemd = true;
  };
}
