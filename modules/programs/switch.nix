{
  config,
  lib,
  pkgs,
  user,
  host,
  ...
}:
{
  options.diced.programs.switch.enable = lib.mkEnableOption "the switch command";

  config = lib.mkIf config.diced.programs.switch.enable {
    home-manager.users.${user}.home.packages = [
      (pkgs.writeShellApplication {
        name = "switch";
        runtimeInputs = [ pkgs.nh ];
        runtimeEnv.CONFIG_NAME = host;
        text = builtins.readFile ../../scripts/switch.sh;
      })
    ];
  };
}
