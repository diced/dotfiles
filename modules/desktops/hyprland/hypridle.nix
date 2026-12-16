{
  config,
  lib,
  user,
  ...
}:
let
  cfg = config.diced.desktops.hyprland;
  home = config.home-manager.users.${user};
  timeout = 300;
in
{
  options.diced.desktops.hyprland.hypridle.enable = lib.mkEnableOption "hypridle";

  config = lib.mkIf (cfg.enable && cfg.hypridle.enable) {
    home-manager.users.${user}.services.hypridle = {
      enable = true;
      settings = {
        general = {
          after_sleep_cmd = "hyprctl dispatch dpms on";
        }
        // lib.optionalAttrs home.programs.hyprlock.enable {
          lock_cmd = "pidof hyprlock || hyprlock";
          before_sleep_cmd = "loginctl lock-session";
        };

        listener = [
          {
            timeout = timeout - 10;
            on-timeout = "brillo -O; brillo -q -u 300000 -S 5";
            on-resume = "brillo -I -u 300000";
          }
        ]
        ++ lib.optional home.programs.hyprlock.enable {
          inherit timeout;
          on-timeout = "loginctl lock-session";
        }
        ++ [
          {
            timeout = timeout + 60;
            on-timeout = "hyprctl dispatch dpms off";
            on-resume = "hyprctl dispatch dpms on";
          }
          {
            timeout = timeout + 60;
            on-timeout = "systemctl suspend";
          }
        ];
      };
    };
  };
}
