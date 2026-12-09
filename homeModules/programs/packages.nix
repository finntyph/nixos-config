{ pkgs, ... }:
{
  home.packages = with pkgs; [
    brightnessctl
    grim
    krita
    osu-lazer-bin
    playerctl
    slurp
    telegram-desktop
    unzip
    vlc
    wl-clipboard
  ];

  programs.luciole.enable = true;
}
