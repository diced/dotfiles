{ config, lib, ... }:
{
  options.diced.services.openssh.enable = lib.mkEnableOption "OpenSSH";

  config = lib.mkIf config.diced.services.openssh.enable {
    services.openssh.enable = true;
  };
}
