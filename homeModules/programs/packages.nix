{ pkgs, inputs, ... }:
{
  home.packages = with pkgs; [
    (inputs.veadotube.packages."x86_64-linux".veadotube-mini.override {
      # the .zip name tells the build how to unpack it
      overrideSrc = builtins.path {
        path = inputs.veadotube-zip.outPath;
        name = "veadotube-mini.zip";
      };
    })
    brightnessctl
    discord
    gimp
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
