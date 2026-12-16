{
  config,
  lib,
  user,
  ...
}:
let
  cfg = config.diced.desktops.hyprland;
in
{
  options.diced.desktops.hyprland.hyprpaper.enable = lib.mkEnableOption "hyprpaper";

  config = lib.mkIf (cfg.enable && cfg.hyprpaper.enable) {
    home-manager.users.${user}.services.hyprpaper = {
      enable = true;
      settings = {
        ipc = "on";
        splash = false;
        wallpaper = [
          {
            monitor = "";
            path = "${./nix-dark.png}";
          }
        ];
      };
    };
  };
}
