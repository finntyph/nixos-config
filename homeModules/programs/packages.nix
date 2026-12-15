{ pkgs, ... }:
{
  home.packages = with pkgs; [
    brightnessctl
    discord
    grim
    krita
    osu-lazer-bin
    luciole
    playerctl
    poptracker
    slurp
    swaybg
    telegram-desktop
    unzip
    vlc
    wl-clipboard
  ];
}
