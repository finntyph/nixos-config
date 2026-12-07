{ config, ... }:
{
  wayland.windowManager.mango.settings = {
    blur = 1;
    blur_params = {
      radius = 3;
      num_passes = 2;
    };

    # Cursor theme/size come from home.pointerCursor (see ../cursor.nix)
    env = [
      "XCURSOR_THEME,${config.home.pointerCursor.name}"
      "XCURSOR_SIZE,${toString config.home.pointerCursor.size}"
    ];
  };
}
