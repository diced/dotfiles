{
  config,
  constants,
  lib,
  pkgs,
  ...
}:
let
  scopes = [
    "openid"
    "email"
    "profile"
  ];
in
{
  options.diced.services.kanidm.enable = lib.mkEnableOption "Kanidm";

  config = lib.mkIf config.diced.services.kanidm.enable {
    sops.secrets."services/kanidm/idm_admin_password" = {
      owner = "kanidm";
      restartUnits = [ "kanidm.service" ];
    };

    services = {
      kanidm = {
        package = pkgs.kanidm_1_12.withSecretProvisioning;

        server = {
          enable = true;

          settings = {
            domain = "idm.${constants.domain}";
            origin = "https://idm.${constants.domain}";

            bindaddress = "127.0.0.1:8443";

            tls_chain = "/var/lib/acme/diced-sh/fullchain.pem";
            tls_key = "/var/lib/acme/diced-sh/key.pem";
          };
        };

        client = {
          enable = true;

          settings.uri = "https://idm.${constants.domain}";
        };

        provision = {
          enable = true;
          autoRemove = false;
          idmAdminPasswordFile = config.sops.secrets."services/kanidm/idm_admin_password".path;

          groups = {
            sonarr_users.overwriteMembers = false;
            radarr_users.overwriteMembers = false;
            prowlarr_users.overwriteMembers = false;
            autobrr_users.overwriteMembers = false;
            zipline_users.overwriteMembers = false;
            komodo_users.overwriteMembers = false;
            wakapi_users.overwriteMembers = false;
          };

          systems.oauth2 = {
            wakapi = {
              displayName = "Wakapi";
              imageFile = ./wakapi.svg;
              originLanding = "https://wakapi.${constants.domain}";
              originUrl = "https://wakapi.${constants.domain}/oidc/kanidm/callback";
              preferShortUsername = true;
              allowInsecureClientDisablePkce = true;
              scopeMaps.wakapi_users = scopes;
            };

            komodo = {
              displayName = "Komodo";
              imageFile = ./komodo.svg;
              originLanding = "https://komodo.${constants.domain}";
              originUrl = "https://komodo.${constants.domain}/auth/oidc/callback";
              preferShortUsername = true;
              scopeMaps.komodo_users = scopes;
            };

            zipline = {
              displayName = "Zipline";
              imageFile = ./zipline.svg;
              originLanding = "https://z.${constants.domain}";
              originUrl = "https://z.${constants.domain}/api/auth/oauth/oidc";
              preferShortUsername = true;
              scopeMaps.zipline_users = scopes ++ [ "offline_access" ];
            };

            sonarr_whatbox = {
              displayName = "Sonarr";
              imageFile = ./sonarr.svg;
              originLanding = "https://sonarr.box.${constants.domain}";
              originUrl = "https://sonarr.box.${constants.domain}/oauth2/callback";
              scopeMaps.sonarr_users = scopes;
            };

            radarr_whatbox = {
              displayName = "Radarr";
              imageFile = ./radarr.svg;
              originLanding = "https://radarr.box.${constants.domain}";
              originUrl = "https://radarr.box.${constants.domain}/oauth2/callback";
              scopeMaps.radarr_users = scopes;
            };

            prowlarr_whatbox = {
              displayName = "Prowlarr";
              imageFile = ./prowlarr.svg;
              originLanding = "https://prowlarr.box.${constants.domain}";
              originUrl = "https://prowlarr.box.${constants.domain}/oauth2/callback";
              scopeMaps.prowlarr_users = scopes;
            };

            autobrr_whatbox = {
              displayName = "autobrr";
              imageFile = ./autobrr.svg;
              originLanding = "https://autobrr.box.${constants.domain}";
              originUrl = "https://autobrr.box.${constants.domain}/api/auth/oidc/callback";
              scopeMaps.autobrr_users = scopes;
            };
          };
        };
      };
    };

    services.caddy.virtualHosts."idm.${constants.domain}" = {
      useACMEHost = "diced-sh";
      extraConfig = ''
        reverse_proxy 127.0.0.1:8443 {
          header_up Host idm.${constants.domain}

          transport http {
            tls
            tls_server_name idm.${constants.domain}
          }
        }
      '';
    };

    users.users.kanidm.extraGroups = [ "caddy" ];

    security.acme.certs."diced-sh".reloadServices = [
      "kanidm.service"
    ];
  };
}
