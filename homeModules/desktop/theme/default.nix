{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfgDir = config.xdg.configHome;
  tpl = name: "${cfgDir}/matugen/templates/${name}";

  # `wallpaper <image>` sets the wallpaper and regenerates the theme from it;
  # `wallpaper --random` picks from ~/Pictures/wallpapers; `--restore` is for login
  wallpaper = pkgs.writeShellApplication {
    name = "wallpaper";
    runtimeInputs = with pkgs; [
      coreutils
      findutils
      matugen
      procps
      swaybg
      util-linux
    ];
    text = builtins.readFile ./wallpaper.sh;
  };

  # Hues that matugen shifts toward the wallpaper, used for terminal colors
  ansi = {
    red = "#e06c75";
    green = "#98c379";
    yellow = "#e5c07b";
    blue = "#61afef";
    magenta = "#c678dd";
    cyan = "#56b6c2";
  };

  outputDirs = [
    "ghostty/themes"
    "waybar"
    "mako"
    "fuzzel"
    "mango"
    "gtk-3.0"
    "gtk-4.0"
  ];
in
{
  home.packages = [
    pkgs.matugen
    wallpaper
  ];

  xdg.configFile."matugen/templates".source = ./templates;

  xdg.configFile."matugen/config.toml".source = (pkgs.formats.toml { }).generate "matugen-config.toml" {
    config.custom_colors = lib.mapAttrs (_: color: {
      inherit color;
      blend = true;
    }) ansi;

    templates = {
      ghostty = {
        input_path = tpl "ghostty";
        output_path = "${cfgDir}/ghostty/themes/matugen";
        post_hook = "pkill -SIGUSR2 ghostty";
      };
      waybar = {
        input_path = tpl "waybar.css";
        output_path = "${cfgDir}/waybar/colors.css";
        post_hook = "pkill -SIGUSR2 waybar";
      };
      mako = {
        input_path = tpl "mako";
        output_path = "${cfgDir}/mako/colors";
        post_hook = "makoctl reload";
      };
      fuzzel = {
        input_path = tpl "fuzzel.ini";
        output_path = "${cfgDir}/fuzzel/colors.ini";
      };
      mango = {
        input_path = tpl "mango.conf";
        output_path = "${cfgDir}/mango/colors.conf";
        post_hook = "mmsg dispatch reload_config";
      };
      gtk3 = {
        input_path = tpl "gtk.css";
        output_path = "${cfgDir}/gtk-3.0/gtk.css";
      };
      gtk4 = {
        input_path = tpl "gtk.css";
        output_path = "${cfgDir}/gtk-4.0/gtk.css";
      };
      pywalfox = {
        input_path = tpl "pywal.json";
        output_path = "${config.xdg.cacheHome}/wal/colors.json";
        post_hook = "pywalfox update";
      };
    };
  };

  # The apps include/import the generated files, so they must exist before first
  # login; seed them from a default color until a wallpaper has been set.
  home.activation.seedTheme = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
    ${lib.concatMapStringsSep "\n" (d: ''run mkdir -p "${cfgDir}/${d}"'') outputDirs}
    run mkdir -p "${config.xdg.cacheHome}/wal"
    if [ ! -e "${cfgDir}/waybar/colors.css" ]; then
      run ${pkgs.matugen}/bin/matugen color hex "#cba6f7" -m dark -t scheme-content || true
    fi
  '';
}
