{
  config,
  importModules,
  lib,
  pkgs,
  user,
  ...
}:
{
  imports = lib.remove ./settings.nix (importModules ./.);

  options.diced.desktops.hyprland.enable = lib.mkEnableOption "Hyprland";

  config = lib.mkIf config.diced.desktops.hyprland.enable {
    programs.hyprland.enable = true;
    xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    hardware.brillo.enable = true;

    home-manager.users.${user} = {
      imports = [ ./settings.nix ];
      wayland.systemd.target = "hyprland-session.target";
    };
  };
}
