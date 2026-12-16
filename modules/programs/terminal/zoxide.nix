{
  config,
  lib,
  user,
  ...
}:
{
  options.diced.programs.terminal.zoxide.enable = lib.mkEnableOption "zoxide";

  config = lib.mkIf config.diced.programs.terminal.zoxide.enable {
    home-manager.users.${user} = {
      programs.zoxide.enable = true;
      home.shellAliases.cd = "z";
    };
  };
}
