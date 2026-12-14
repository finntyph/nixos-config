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
    virt-manager
    wget
  ];

  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  programs.gamemode.enable = true;

  programs.nix-ld = {
    enable = true;
  };
}
