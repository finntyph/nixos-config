{ inputs, pkgs, ... }:
{
  imports = [
    inputs.mango.hmModules.mango
    ./programs
    ./desktop
    ./system
  ];

  home.username = "finn";
  home.homeDirectory = "/home/finn";

  xdg = {
    enable = true;
    userDirs = {
      enable = true;
      createDirectories = true;
    };
  };

  home.stateVersion = "27.05";
}
