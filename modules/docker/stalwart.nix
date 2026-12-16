{
  config,
  constants,
  lib,
  ...
}:
let
  cfg = config.diced.docker.stalwart;
in
{
  options.diced.docker.stalwart = {
    enable = lib.mkEnableOption "Stalwart";
    dataDir = lib.mkOption {
      type = lib.types.externalPath;
      default = "/block/stalwart";
      description = "Persistent data directory for stalwart.";
    };
  };

  config = lib.mkIf cfg.enable {
    virtualisation.arion.projects.stalwart.settings = {
      services = {
        stalwart.service = {
          image = "stalwartlabs/stalwart:v0.15.5";
          restart = "unless-stopped";

          ports = [
            "8080:8080"
            "25:25"
            "465:465"
            "993:993"
            "995:995"
          ];

          volumes = [
            "${cfg.dataDir}:/opt/stalwart"
          ];

          environment = {
            TZ = constants.timeZone;
          };
        };
      };
    };

    services.caddy.virtualHosts."mail.${constants.domain}".extraConfig = ''
      reverse_proxy 127.0.0.1:8080 {
        header_up Host {upstream_hostport}
        header_up X-Forwarded-Proto {scheme}
      }
    '';

    networking.firewall.allowedTCPPorts = [
      25
      465
      993
      995
    ];
  };
}
