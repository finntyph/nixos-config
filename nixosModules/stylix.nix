{ pkgs, ... }:
{
  stylix = {
    enable = true;
    cursor = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Classic-Right";
      size = 24;
    };
    
    image = ./../../Pictures/wallpapers/pokemon-village.jpg;

    polarity = "dark";

    opacity.terminal = 0.85;
  };
}
