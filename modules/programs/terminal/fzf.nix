{
  config,
  lib,
  user,
  ...
}:
{
  options.diced.programs.terminal.fzf.enable = lib.mkEnableOption "fzf";

  config = lib.mkIf config.diced.programs.terminal.fzf.enable {
    home-manager.users.${user}.programs.fzf.enable = true;
  };
}
