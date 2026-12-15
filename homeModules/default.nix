{ inputs, lib, config, ... }:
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
    userDirs.enable = true;
  };

  home.file = lib.genAttrs
    [ "Desktop" "Documents" "Downloads" "Games" "Music" "Pictures"
    "PopTracker" "Projects" "Public" "Templates" "Videos" ]
    (name: {
    source = config.lib.file.mkOutOfStoreSymlink "/data/shared/${name}";
    });
  
  home.stateVersion = "27.05";
}
