{
  config,
  lib,
  user,
  pkgs,
  ...
}:
let
  cfg = config.diced.desktops.gnome;
in
{
  options.diced.desktops.gnome = {
    enable = lib.mkEnableOption "GNOME";
    customize = lib.mkEnableOption "personal GNOME dconf settings and extensions";
    minimal = lib.mkEnableOption "a minimal GNOME installation";
  };

  config = lib.mkIf cfg.enable {
    services = {
      displayManager.gdm.enable = true;
      desktopManager.gnome.enable = true;
      gnome = lib.mkIf cfg.minimal {
        core-apps.enable = false;
        core-developer-tools.enable = false;
        games.enable = false;
      };
    };

    environment.gnome.excludePackages =
      with pkgs;
      if cfg.minimal then
        [
          gnome-tour
          gnome-user-docs
        ]
      else
        [
          geary
          gnome-backgrounds
          gnome-console
          gnome-contacts
          gnome-logs
          gnome-maps
          gnome-music
          gnome-text-editor
          gnome-tour
          gnome-weather
          totem
          yelp
          epiphany
        ];

    home-manager.users.${user} = lib.mkIf cfg.customize ./settings.nix;
  };
}
