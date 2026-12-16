{
  config,
  lib,
  user,
  ...
}:
{
  options.diced.programs.terminal.fastfetch.enable = lib.mkEnableOption "Fastfetch";

  config = lib.mkIf config.diced.programs.terminal.fastfetch.enable {
    home-manager.users.${user}.programs.fastfetch.enable = true;
  };
}
