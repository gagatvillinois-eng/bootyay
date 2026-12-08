# Launch the Jelly kiosk on the main console
if [ -z "$WAYLAND_DISPLAY" ] && [ "$(tty)" = "/dev/tty1" ]; then
  export XDG_RUNTIME_DIR=/run/user/$(id -u)
  exec sway
fi
