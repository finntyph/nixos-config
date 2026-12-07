{ pkgs, ... }:
let
  # Workaround for Discord 1.0.171 ignoring bundled modules.
  # Remove once the nixpkgs fix lands (see NixOS/nixpkgs#596428).
  patchedDiscord = pkgs.discord.override {
    unwrappedDiscord = pkgs.discord.unwrappedDiscord.overrideAttrs (old: {
      nativeBuildInputs = old.nativeBuildInputs ++ [ pkgs.jq ];
      postInstall = (old.postInstall or "") + ''
        				for app in $out/opt/*/; do
        					jq --arg root "''${app}modules" '. + { disableUpdater: true, localModulesRoot: $root }' \
        						"$app/resources/build_info.json" > build_info.json
        					install -m444 build_info.json "$app/resources/build_info.json"
        				done
        			'';
    });
  };
in
{
  programs.discord = {
    enable = true;
    package = patchedDiscord;
  };
}
