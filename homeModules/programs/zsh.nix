{ pkgs, ... }:
{
  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    shellAliases = {
      nrs = "sudo -v && sudo nixos-rebuild switch --flake ~/nixos-config --log-format internal-json -v |& nom --json";
      nru = "nix flake update --flake ~/nixos-config && nrs";
    };

    initContent = ''
      # Load GITHUB_TOKEN on demand instead of spawning `gh` on every shell open
      gh-env() {
        export GITHUB_TOKEN="$(${pkgs.gh}/bin/gh auth token)"
      }
      if [[ $- == *i* ]]; then
        fastfetch
      fi
    '';
  };

  # Add Nix-output-monitor
  home.packages = [ pkgs.nix-output-monitor ];

  # Colored ls / dir listings, using the terminal palette
  programs.eza = {
    enable = true;
    enableZshIntegration = true;
    colors = "auto";
  };

  # Prompt that uses ANSI palette names rather than hex codes
  programs.starship = {
    enable = true;
    enableZshIntegration = true;
    settings = {
      format = "$directory$git_branch$git_status$character";
      directory.style = "bold blue";
      git_branch.style = "magenta";
      git_status.style = "yellow";
      character = {
        success_symbol = "[❯](bold green)";
        error_symbol = "[❯](bold red)";
      };
    };
  };
}
