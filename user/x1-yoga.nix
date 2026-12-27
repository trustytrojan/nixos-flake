{
  config,
  pkgs,
  lib,
  ...
}:

# X1 Yoga-specific Home-Manager options
{
  wayland.windowManager.sway.config.output.eDP-1.scale = "1.5";
}
