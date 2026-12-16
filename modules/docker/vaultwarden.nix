{
  config,
  constants,
  lib,
  ...
}:
let
  cfg = config.diced.docker.vaultwarden;
in
{
  options.diced.docker.vaultwarden = {
    enable = lib.mkEnableOption "Vaultwarden";
    dataDir = lib.mkOption {
      type = lib.types.externalPath;
      default = "/block/vaultwarden";
      description = "Persistent data directory for vaultwarden.";
    };
  };

  config = lib.mkIf cfg.enable {
    sops = {
      secrets = {
        "services/vw/smtp_host" = { };
        "services/vw/smtp_port" = { };
        "services/vw/smtp_from" = { };
        "services/vw/smtp_username" = { };
        "services/vw/smtp_password" = { };
      };

      templates."services.vw.env".content = ''
        SMTP_HOST=${config.sops.placeholder."services/vw/smtp_host"}
        SMTP_PORT=${config.sops.placeholder."services/vw/smtp_port"}
        SMTP_FROM=${config.sops.placeholder."services/vw/smtp_from"}
        SMTP_USERNAME=${config.sops.placeholder."services/vw/smtp_username"}
        SMTP_PASSWORD=${config.sops.placeholder."services/vw/smtp_password"}
      '';
    };

    virtualisation.arion.projects.vaultwarden.settings = {
      services.vaultwarden = {
        service = {
          image = "vaultwarden/server:latest";
          restart = "unless-stopped";

          volumes = [
            "${cfg.dataDir}/data:/data"
          ];

          ports = [
            "8001:80"
          ];

          env_file = [
            config.sops.templates."services.vw.env".path
          ];
          environment = {
            SMTP_SECURITY = "force_tls";
            DOMAIN = "https://vw.${constants.domain}";
            SIGNUPS_ALLOWED = "false";
            TZ = constants.timeZone;
          };
        };
      };
    };

    services.caddy.virtualHosts."http://vw.${constants.domain}".extraConfig =
      "reverse_proxy 127.0.0.1:8001";
  };
}
