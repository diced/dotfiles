{
  config,
  lib,
  user,
  ...
}:
{
  options.diced.programs.gpg.enable = lib.mkEnableOption "GnuPG";

  config = lib.mkIf config.diced.programs.gpg.enable {
    home-manager.users.${user}.programs.gpg.enable = true;
  };
}
