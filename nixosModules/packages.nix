{ pkgs, ... }:
let
  snfm = pkgs.callPackage ../pkgs/snfm.nix { };
in

{
  environment.systemPackages = with pkgs; [
    fuzzel
    git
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
