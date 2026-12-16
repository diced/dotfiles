{
  config,
  lib,
  user,
  ...
}:
{
  options.diced.programs.terminal.tealdeer.enable = lib.mkEnableOption "tealdeer";

  config = lib.mkIf config.diced.programs.terminal.tealdeer.enable {
    home-manager.users.${user}.programs.tealdeer.enable = true;
  };
}
