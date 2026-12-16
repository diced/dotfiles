{
  config,
  lib,
  pkgs,
  user,
  constants,
  ...
}:
let
  cfg = config.diced.programs.git;
in
{
  options.diced.programs.git = {
    enable = lib.mkEnableOption "Git";
    systemWide = lib.mkEnableOption "installing Git for all users";
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = lib.optional cfg.systemWide pkgs.git;

    home-manager.users.${user}.programs.git = {
      enable = true;
      settings.user = {
        name = user;
        email = "git@${constants.domain}";
      };

      signing = {
        key = "436B2B0FA0DCA354";
        signByDefault = true;
      };
    };
  };
}
