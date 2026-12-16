{
  config,
  constants,
  lib,
  ...
}:
let
  cfg = config.diced.docker.zipline;
in
{
  options.diced.docker.zipline = {
    enable = lib.mkEnableOption "Zipline";
    dataDir = lib.mkOption {
      type = lib.types.externalPath;
      default = "/block/zipline";
      description = "Persistent data directory for zipline.";
    };
  };

  config = lib.mkIf cfg.enable {
    sops = {
      secrets = {
        "services/zipline/secret" = { };
        "services/zipline/pg_password" = { };
        "services/zipline/oidc_client_secret" = { };
      };

      templates."services.zipline.env".content = ''
        POSTGRES_PASSWORD=${config.sops.placeholder."services/zipline/pg_password"}
        DATABASE_URL=postgres://zipline:${
          config.sops.placeholder."services/zipline/pg_password"
        }@postgresql:5432/zipline
        CORE_SECRET=${config.sops.placeholder."services/zipline/secret"}
      '';

      templates."services.zipline.oidc.env" = {
        content = ''
          OAUTH_OIDC_CLIENT_SECRET=${config.sops.placeholder."services/zipline/oidc_client_secret"}
        '';
        restartUnits = [ "arion-zipline.service" ];
      };
    };

    virtualisation.arion.projects.zipline.settings = {
      services = {
        postgresql = {
          service = {
            image = "postgres:16";
            restart = "unless-stopped";
            env_file = [ config.sops.templates."services.zipline.env".path ];
            environment = {
              POSTGRES_USER = "zipline";
              POSTGRES_DB = "zipline";
            };
            volumes = [
              "${cfg.dataDir}/pgdata:/var/lib/postgresql/data"
            ];
            healthcheck = {
              test = [
                "CMD"
                "pg_isready"
                "-U"
                "zipline"
              ];
              interval = "10s";
              timeout = "5s";
              retries = 5;
            };
          };
        };

        zipline = {
          service = {
            image = "ghcr.io/diced/zipline:latest";
            restart = "unless-stopped";
            ports = [ "3002:3000" ];
            depends_on = [ "postgresql" ];

            volumes = [
              "${cfg.dataDir}/uploads:/zipline/uploads"
              "${cfg.dataDir}/public:/zipline/public"
              "${cfg.dataDir}/themes:/zipline/themes"
            ];

            healthcheck = {
              test = [
                "CMD"
                "wget"
                "-q"
                "--spider"
                "http://0.0.0.0:3000/api/healthcheck"
              ];
              interval = "15s";
              timeout = "2s";
              retries = 2;
            };

            env_file = [
              config.sops.templates."services.zipline.env".path
              config.sops.templates."services.zipline.oidc.env".path
            ];
            environment = {
              TZ = constants.timeZone;
              CORE_RETURN_HTTPS_URLS = "true";
              FEATURES_OAUTH_REGISTRATION = "true";

              OAUTH_LOGIN_ONLY = "true";
              OAUTH_BYPASS_LOCAL_LOGIN = "true";
              OAUTH_OIDC_CLIENT_ID = "zipline";
              OAUTH_OIDC_AUTHORIZE_URL = "https://idm.${constants.domain}/ui/oauth2";
              OAUTH_OIDC_TOKEN_URL = "https://idm.${constants.domain}/oauth2/token";
              OAUTH_OIDC_USERINFO_URL = "https://idm.${constants.domain}/oauth2/openid/zipline/userinfo";
              OAUTH_OIDC_REDIRECT_URI = "https://z.${constants.domain}/api/auth/oauth/oidc";
            };
          };
        };
      };
    };

    services.caddy.virtualHosts."http://z.${constants.domain}".extraConfig =
      "reverse_proxy 127.0.0.1:3002";
  };
}
