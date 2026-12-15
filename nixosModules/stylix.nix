{ pkgs, ... }:
{
  stylix = {
    enable = true;
    enableReleaseChecks = false;

    cursor = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Classic-Right";
      size = 24;
    };

    fonts = {
      monospace = {
        package = pkgs.jetbrains-mono;
        name = "JetBrains Mono";
      };
      sansSerif = {
        package = pkgs.inter;
        name = "Inter";
      };
    };
    
    opacity = {
      applications = 1;
      desktop = 0.9;
      terminal = 0.85;
    };

    icons = {
      enable = true;
      package = pkgs.papirus-icon-theme;
      light = "Papirus-Light";
      dark = "Papirus-Dark";  
    };
     
    image = /data/shared/Pictures/wallpapers/pokemon-village.jpg;

    polarity = "dark";
  };
}
