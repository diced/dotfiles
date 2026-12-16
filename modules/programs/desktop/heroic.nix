{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.diced.programs.heroic.enable = lib.mkEnableOption "Heroic Games Launcher";

  config = lib.mkIf config.diced.programs.heroic.enable {
    environment.systemPackages = [
      (pkgs.heroic.override {
        extraPkgs = p: [
          p.gamescope
          p.gamemode
        ];
      })
    ];
  };
}
