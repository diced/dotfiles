{
  config,
  lib,
  user,
  ...
}:
let
  cfg = config.diced.services.tailscale;
in
{
  options.diced.services.tailscale = {
    enable = lib.mkEnableOption "Tailscale";
    operator = lib.mkEnableOption "allowing ${user} to manage Tailscale";
  };

  config = lib.mkIf cfg.enable {
    services.tailscale = {
      enable = true;
      openFirewall = true;
      extraSetFlags = lib.optional cfg.operator "--operator=${user}";
      extraUpFlags = [ "--ssh" ];
    };
  };
}
