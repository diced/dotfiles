{ config, lib, ... }:
{
  options.diced.programs.steam.enable = lib.mkEnableOption "Steam";

  config = lib.mkIf config.diced.programs.steam.enable {
    programs.steam = {
      enable = true;
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
      localNetworkGameTransfers.openFirewall = true;
    };
  };
}
