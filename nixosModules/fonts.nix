{ pkgs, ... }:
{
  fonts = {
    packages = with pkgs; [
      dina-font
      fira
      fira-code
      fira-code-symbols
      inter
      jetbrains-mono
      liberation_ttf
      mplus-outline-fonts.githubRelease
      noto-fonts
      noto-fonts-cjk-sans
      noto-fonts-color-emoji
      proggyfonts
      victor-mono
    ];
  };
}
