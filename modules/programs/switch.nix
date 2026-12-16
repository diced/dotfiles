{
  config,
  lib,
  pkgs,
  user,
  host,
  ...
}:
let
  tmux = lib.optional pkgs.stdenv.isLinux pkgs.tmux;
in
{
  options.diced.programs.switch.enable = lib.mkEnableOption "the switch command";

  config = lib.mkIf config.diced.programs.switch.enable {
    home-manager.users.${user}.home.packages = tmux ++ [
      (pkgs.writeShellApplication {
        name = "switch";
        runtimeInputs = [ pkgs.nh ] ++ tmux;
        runtimeEnv.CONFIG_NAME = host;
        text = builtins.readFile ../../scripts/switch.sh;
      })
    ];
  };
}
