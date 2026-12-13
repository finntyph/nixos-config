{ pkgs, ... }:
{
  programs.obs-studio = {
    enable = true;
    plugins = with pkgs.obs-studio-plugins; [
      wlrobs # wlroots screen capture
      obs-livesplit-one
      obs-pipewire-audio-capture # per-app audio capture
      obs-vkcapture # Vulkan/OpenGL game capture
      obs-text-pthread
    ];
  };
}
