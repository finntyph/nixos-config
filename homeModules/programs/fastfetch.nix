{ ... }:
{
  programs.fastfetch = {
    enable = true;
    settings = {
      logo = {
        source = "nixos_small";
        padding.right = 1;
      };
      display = {
        color = "blue";
        separator = " -> ";
      };
      modules = [
        "title"
        "separator"
        "os"
        "kernel"
        "uptime"
        "shell"
        "memory"
        "break"
        "colors"
      ];
    };
  };
}
