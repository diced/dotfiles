{
  config,
  lib,
  pkgs,
  user,
  ...
}:
let
  cfg = config.diced.desktops.hyprland;
  home = config.home-manager.users.${user};
in
{
  options.diced.desktops.hyprland.udiskie.enable = lib.mkEnableOption "udiskie";

  config = lib.mkIf (cfg.enable && cfg.udiskie.enable) {
    services.udisks2.enable = true;

    home-manager.users.${user} = {
      services.udiskie = {
        enable = true;
        tray = "always";
      };
      home.packages = lib.mkBefore [ pkgs.udiskie ];
      systemd.user.services.udiskie = {
        Install.WantedBy = lib.mkForce [ home.wayland.systemd.target ];
        Unit.PartOf = lib.mkForce [ home.wayland.systemd.target ];
      };
    };
  };
}
