{
  lib,
  buildGoModule,
  pkg-config,
  wrapGAppsHook3,
  gtk3,
  libayatana-appindicator
}:

buildGoModule {
  pname = "sni";
  version = "unstable";

  src = (import ../.tack).sni;

  vendorHash = "sha256-mDozXTIhD/ds7nArdzCb8yLubYYm5eb7Oa+HzDuuMFA="; # replace with the hash Nix prints on first build

  subPackages = [ "cmd/sni" ];

  nativeBuildInputs = [
    pkg-config
    wrapGAppsHook3
  ];

  buildInputs = [
    gtk3
    libayatana-appindicator
  ];

  postInstall = ''
    install -Dm644 linux/udev/rules.d/*.rules -t "$out/lib/udev/rules.d"
  '';

  meta = {
    description = "Super Nintendo Interface with gRPC API";
    homepage = "https://github.com/alttpo/sni";
    license = lib.licenses.mit;
    platforms = lib.platforms.linux;
    mainProgram = "sni";
  };
}
