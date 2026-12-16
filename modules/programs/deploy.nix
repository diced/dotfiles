{
  config,
  lib,
  pkgs,
  user,
  ...
}:
{
  options.diced.programs.deploy.enable = lib.mkEnableOption "the deploy-nixos command";

  config = lib.mkIf config.diced.programs.deploy.enable {
    home-manager.users.${user}.home.packages = [
      (pkgs.writeShellScriptBin "deploy-nixos" (builtins.readFile ../../scripts/deploy-nixos.sh))
    ];
  };
}
