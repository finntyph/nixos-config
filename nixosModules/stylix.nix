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
      sansSerif = {
        package = pkgs.inter;
        name = "Inter Variable";
      };
      serif = {
        package = pkgs.noto-fonts;
        name = "Noto Serif";
      };
      monospace = {
        package = pkgs.nerd-fonts.jetbrains-mono;
        name = "JetBrainsMono Nerd Font";
      };
      emoji = {
        package = pkgs.noto-fonts-color-emoji;
        name = "Noto Color Emoji";
      };

      sizes = {
        applications = 12;
        desktop = 18;
        popups = 12;
        terminal = 12;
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
