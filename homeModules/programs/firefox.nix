{ ... }:
{
  programs.firefox = {
    enable = true;

    profiles.default = {
      isDefault = true;
    };

    policies = {
      ExtensionSettings = {
        # Pywalfox
        "pywalfox@frewacom.org" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/pywalfox/latest.xpi";
          installation_mode = "force_installed";
        };

        # uBlock Origin
        "uBlock0@raymondhill.net" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
          installation_mode = "force_installed";
          # Enable ad-blocking in private windows
          private_browsing = true;
          # Pin icon to the toolbar (or "menupanel" to hide in the puzzle menu)
          default_area = "navbar";
        };

        # Proton Pass
        "78272b6fa58f4a1abaac99321d503a20@proton.me" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/proton-pass/latest.xpi";
          installation_mode = "force_installed";
          # Optional: allow autofill in private windows
          private_browsing = true;
          default_area = "navbar";
        };
      };
      OfferToSaveLogins = false;
      DisableTelemetry = true;
    };
  };
}
