{ config, lib, ... }:
{
  options.diced.darwin.touchid.enable = lib.mkEnableOption "Touch ID for sudo";

  config = lib.mkIf config.diced.darwin.touchid.enable {
    security.pam.services.sudo_local.touchIdAuth = true;
  };
}
