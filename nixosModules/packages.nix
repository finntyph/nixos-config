{ pkgs, ... }:
let
  snfm = pkgs.callPackage ../pkgs/snfm.nix { };
in

{
  environment.systemPackages = with pkgs; [
    fuzzel
    git
    perl
    rofi
    slurp
    snfm
    wget
  ];

  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  programs.nix-ld = {
    enable = true;
  };
}
