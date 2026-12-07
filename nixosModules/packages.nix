{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    foot
    fuzzel
    git
    slurp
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
