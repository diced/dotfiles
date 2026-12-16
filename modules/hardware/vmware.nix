{ config, lib, ... }:
{
  options.diced.hardware.vmware.enable = lib.mkEnableOption "VMware guest support";

  config = lib.mkIf config.diced.hardware.vmware.enable {
    virtualisation.vmware.guest.enable = true;
  };
}
