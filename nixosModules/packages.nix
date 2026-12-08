{ pkgs, ... }:
let
  snfm = pkgs.callPackage ../pkgs/snfm.nix { };
in

{
  environment.systemPackages = with pkgs; [
    foot
    fuzzel
    git
    slurp
    snfm
    thunar
    vim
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
