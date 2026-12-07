dir="$HOME/Pictures/wallpapers"
state="${XDG_STATE_HOME:-$HOME/.local/state}/wallpaper"
mkdir -p "$state"

pick_random() {
  find -L "$dir" -type f \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o -iname '*.webp' \) 2>/dev/null | shuf -n 1 || true
}

img=""
case "${1:-}" in
  --restore)
    if [ -f "$state/current" ]; then
      read -r img < "$state/current"
    fi
    if [ ! -f "$img" ]; then
      img="$(pick_random)"
    fi
    ;;
  "" | --random)
    img="$(pick_random)"
    ;;
  *)
    img="$(realpath "$1")"
    ;;
esac

if [ -z "$img" ] || [ ! -f "$img" ]; then
  if [ "${1:-}" = "--restore" ]; then
    exit 0
  fi
  echo "wallpaper: no image found (looked in $dir)" >&2
  exit 1
fi

# Start the new wallpaper first, then drop the old one, so there is no flash
old="$(pgrep -x swaybg || true)"
setsid swaybg -m fill -i "$img" > /dev/null 2>&1 &
sleep 0.3
if [ -n "$old" ]; then
  printf '%s\n' "$old" | xargs -r kill
fi

# Regenerate every themed app's colors (each template has its own reload hook)
matugen image "$img" -m dark -t scheme-content
printf '%s\n' "$img" > "$state/current"
