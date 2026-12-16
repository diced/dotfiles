{ config, lib, ... }:
{
  options.diced.darwin.linux-builder.enable = lib.mkEnableOption "the Linux builder";

  config = lib.mkIf config.diced.darwin.linux-builder.enable {
    nix.linux-builder = {
      enable = true;
      ephemeral = true;
      maxJobs = 4;
      config = {
        services.openssh.enable = true;
        virtualisation = {
          darwin-builder = {
            diskSize = 64 * 1024;
            memorySize = 16 * 1024;
          };
          cores = 8;
        };
      };
    };
  };
}
