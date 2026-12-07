{ pkgs, ... }:
{
  home.packages = with pkgs; [
    brightnessctl
    grim
    krita
    osu-lazer-bin
    playerctl
    pywalfox-native
    slurp
    swaybg
    telegram-desktop
    ungoogled-chromium
    unzip
    vlc
    wl-clipboard
    yazi
  ];
}
