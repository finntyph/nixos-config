{ pkgs, inputs, ... }:
{
  home.packages = with pkgs; [
    (inputs.veadotube.packages."x86_64-linux".veadotube-mini.override {
      overrideSrc = /home/finn/nixos-config/pkgs/veadotube-mini.zip;
    })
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
