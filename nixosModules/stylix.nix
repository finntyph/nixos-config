{ pkgs, ... }:
{
  stylix = {
    enable = true;
    cursor = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Classic-Right";
      size = 24;
    };
    
    image = ./../../Pictures/wallpapers/casualtiesunknown.jpg;

    polarity = "dark";

    opacity.terminal = 0.85;
  };
}
