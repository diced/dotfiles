{
  config,
  lib,
  user,
  ...
}:
{
  options.diced.programs.terminal.bash.enable = lib.mkEnableOption "Bash";

  config = lib.mkIf config.diced.programs.terminal.bash.enable {
    home-manager.users.${user}.programs.bash.enable = true;
  };
}
