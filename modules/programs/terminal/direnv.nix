{
  config,
  lib,
  user,
  ...
}:
{
  options.diced.programs.terminal.direnv.enable = lib.mkEnableOption "direnv";

  config = lib.mkIf config.diced.programs.terminal.direnv.enable {
    home-manager.users.${user}.programs.direnv = {
      enable = true;
      nix-direnv.enable = true;
      silent = true;
    };
  };
}
