{ inputs, config, ... }:
{
  imports = [
    inputs.umbriel.homeModules.default
    ./appearance.nix
  ];

  programs.umbriel.enable = true;

  # later files override earlier ones
  programs.umbriel.settings.include.files = [
    "${config.programs.umbriel.package}/share/umbriel/config.toml"
    "${config.home.homeDirectory}/nixos-config/umbriel.toml"
  ];
}
