{
  config,
  lib,
  user,
  ...
}:
{
  options.diced.programs.terminal.ripgrep.enable = lib.mkEnableOption "ripgrep";

  config = lib.mkIf config.diced.programs.terminal.ripgrep.enable {
    home-manager.users.${user} = {
      programs.ripgrep.enable = true;
      home.shellAliases.grep = "rg --color=always";
    };
  };
}
