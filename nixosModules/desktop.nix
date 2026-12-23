{ pkgs, ... }:
{
  # Enables Gnome Keyring to store secrets for applications. 
  security.soteria.enable = true;

  # Enable Sway.
  programs.sway = {
    enable = true;
    package = pkgs.swayfx;
    wrapperFeatures.gtk = true;
  };

  # Enable Screenshotting
  xdg.portal = {
    enable = true;
    wlr.enable = true;
  };
  systemd.user.services.xdg-desktop-portal-wlr.path = [
    pkgs.fuzzel
  ];
}
