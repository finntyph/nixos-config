{ ... }:
{
  programs.fuzzel = {
    enable = true;
    settings.main = {
      width = 40;
      terminal = "ghostty -e";
    };
  };
}
