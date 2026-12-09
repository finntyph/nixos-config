{ lib, ... }:
let
  # Mod+1..9 view tag, Mod+Shift+1..9 move the window there
  workspaceBinds = lib.concatMap (
    n:
    let
      s = toString n;
    in
    [
      "SUPER,${s},view,${s}"
      "SUPER+SHIFT,${s},tag,${s}"
    ]
  ) (lib.range 1 9);
in
{
  wayland.windowManager.mango.settings = {
    bind = [
      # Applications and session
      "SUPER,Return,spawn,ghostty"
      "SUPER,space,spawn,fuzzel"
      "SUPER,e,spawn,luciole"
      "SUPER,q,killclient"
      "SUPER,Escape,quit"
      "SUPER,r,reload_config"
      "SUPER+SHIFT,w,spawn,wallpaper --random"

      # Screenshots (region / whole desktop, copied to the clipboard)
      ''SUPER,p,spawn_shell,grim -g "$(slurp)" - | wl-copy''
      "CTRL+SHIFT+SUPER,p,spawn_shell,grim - | wl-copy"

      # Focus and movement
      "SUPER,Left,focusdir,left"
      "SUPER,Down,focusdir,down"
      "SUPER,Up,focusdir,up"
      "SUPER,Right,focusdir,right"
      "SUPER,h,focusdir,left"
      "SUPER,j,focusdir,down"
      "SUPER,k,focusdir,up"
      "SUPER,l,focusdir,right"
      "SUPER,F1,focusstack,next"
      "SUPER+SHIFT,Left,exchange_client,left"
      "SUPER+SHIFT,Down,exchange_client,down"
      "SUPER+SHIFT,Up,exchange_client,up"
      "SUPER+SHIFT,Right,exchange_client,right"

      # Window state and layout
      "SUPER,t,togglefloating"
      "SUPER,m,togglemaximizescreen"
      "SUPER,f,togglefullscreen"
      "SUPER+CTRL,f,togglefakefullscreen"
      "SUPER,minus,setmfact,-0.02"
      "SUPER,equal,setmfact,+0.02"
      "SUPER,w,switch_layout"
      "SUPER,o,toggleoverview"
    ]
    ++ workspaceBinds;

    # Media, volume and brightness (also work on the lock screen)
    bindl = [
      "NONE,XF86AudioRaiseVolume,spawn,wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"
      "NONE,XF86AudioLowerVolume,spawn,wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"
      "NONE,XF86AudioMute,spawn,wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"
      "NONE,XF86AudioPlay,spawn,playerctl play-pause"
      "NONE,XF86AudioNext,spawn,playerctl next"
      "NONE,XF86AudioPrev,spawn,playerctl previous"
      "NONE,XF86MonBrightnessUp,spawn,brightnessctl s +5%"
      "NONE,XF86MonBrightnessDown,spawn,brightnessctl s 5%-"
    ];

    mousebind = [
      "SUPER,btn_left,moveresize,curmove"
      "SUPER,btn_right,moveresize,curresize"
    ];
  };
}
