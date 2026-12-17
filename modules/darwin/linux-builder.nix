{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.diced.darwin.linux-builder.enable = lib.mkEnableOption "the Linux builder";

  config = lib.mkIf config.diced.darwin.linux-builder.enable {
    nix.linux-builder = {
      enable = true;
      package = pkgs.unstable.darwin.linux-builder-vz;
      config.virtualisation.vz.idleTimeout = 120;
    };
  };
}
