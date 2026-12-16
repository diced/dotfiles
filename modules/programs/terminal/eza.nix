{
  config,
  lib,
  user,
  ...
}:
{
  options.diced.programs.terminal.eza.enable = lib.mkEnableOption "eza";

  config = lib.mkIf config.diced.programs.terminal.eza.enable {
    home-manager.users.${user}.programs.eza = {
      enable = true;
      git = true;
      icons = "auto";
    };
  };
}
