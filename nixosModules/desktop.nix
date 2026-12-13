{ pkgs, ... }:
{
  # Window titles with newlines produce multi-line chooser labels that can
  # never match the single line the chooser returns. Flatten them on receipt.
  nixpkgs.overlays = [
    (final: prev: {
      xdg-desktop-portal-wlr = prev.xdg-desktop-portal-wlr.overrideAttrs (old: {
        postPatch = (old.postPatch or "") + ''
          substituteInPlace src/screencast/wlr_screencast.c \
            --replace-fail "toplevel->title = strdup(title);" \
            "toplevel->title = strdup(title); for (char *p = toplevel->title; *p; p++) if (*p == '\\n' || *p == '\\r') *p = ' ';"
        '';
      });
    })
  ];

  services.gvfs.enable = true;
  security.soteria.enable = true;

  programs.mango.enable = true;

  services.greetd = {
    enable = true;
    settings = rec {
      initial_session = {
        command = "${pkgs.mango}/bin/mango";
        user = "finn";
      };
    default_session = initial_session;
    };
  };

  xdg.portal = {
    enable = true;
    wlr = {
      enable = true;
      settings.screencast = {
        max_fps = 30;
        chooser_type = "dmenu";
        chooser_cmd = "${pkgs.fuzzel}/bin/fuzzel --dmenu --prompt 'Select Window/Monitor'";
      };
    };
    extraPortals = with pkgs; [
      xdg-desktop-portal-gtk
      xdg-desktop-portal-wlr
    ];
    config = {
      mango = {
        default = [ "gtk" ];
        "org.freedesktop.impl.portal.ScreenCast" = [ "wlr" ];
        "org.freedesktop.impl.portal.Screenshot" = [ "wlr" ];
        "org.freedesktop.impl.portal.Secret" = [ "gnome-keyring" ];
        "org.freedesktop.impl.portal.Inhibit" = [ ];
      };
    };
  };
}
