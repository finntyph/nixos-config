{ pkgs, ... }: {
  # Enables Keyring to store secrets for applications 
  security.soteria.enable = true;

  # Enable login greeter
  services.displayManager.noctalia-greeter = {
    enable = true;
    passwordlessSyncUsers = [ "finn" ];
    settings = {
      cursor.size = 24;
    };
    cursorTheme = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Classic-Right";
    };
  };
 
  # Enable Sway
  # programs.sway = {
  #   enable = true;
  #   wrapperFeatures.gtk = true;
  # };

  # Enable river classic
  # programs.river-classic = {
  #   enable = true;
  # };

  # Enable Umbriel
  programs.umbriel.enable = true;

  # Enable Screenshotting
  xdg.portal = {
    enable = true;
    wlr.enable = true;
  };
  systemd.user.services.xdg-desktop-portal-wlr.path = [
    pkgs.fuzzel
  ];
}
