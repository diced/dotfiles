{
  config,
  lib,
  user,
  ...
}:
{
  options.diced.programs.nh.enable = lib.mkEnableOption "nh";

  config = lib.mkIf config.diced.programs.nh.enable {
    home-manager.users.${user} = { config, ... }: {
      programs.nh = {
        enable = true;
        flake = "path:${config.home.homeDirectory}/nix";
      };
    };
  };
}
