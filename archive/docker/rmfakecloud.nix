{ dataDir }:
{ config, pkgs, ... }:

{
  sops = {
    secrets."services/rmfakecloud/jwt_secret" = { };
    templates."services.rmfakecloud.env" = {
      content = ''
        JWT_SECRET_KEY=${config.sops.placeholder."services/rmfakecloud/jwt_secret"}
      '';
      restartUnits = [ "arion-rmfakecloud.service" ];
    };
  };

  virtualisation.arion.projects.rmfakecloud.settings.services.rmfakecloud = {
    out.service.init = true;
    service = {
      image = "ddvk/rmfakecloud:latest";
      restart = "unless-stopped";
      ports = [ "127.0.0.1:3050:3000" ];
      volumes = [ "${dataDir}/data:/data" ];
      env_file = [ config.sops.templates."services.rmfakecloud.env".path ];
      environment = {
        TZ = "America/Los_Angeles";
        PORT = "3000";
        DATADIR = "/data";
        STORAGE_URL = "https://rm.diced.sh";
        RM_HTTPS_COOKIE = "true";
        RM_TRUST_PROXY = "true";
      };
    };
  };

  systemd.services.arion-rmfakecloud = {
    after = [ "iscsi-oracle-login.service" ];
    requires = [ "iscsi-oracle-login.service" ];
    preStart = ''
      ${pkgs.coreutils}/bin/install -d -m 0700 ${dataDir}/data
    '';
  };

  services.caddy.virtualHosts."http://rm.diced.sh".extraConfig = ''
    reverse_proxy 127.0.0.1:3050 {
      header_up X-Forwarded-Proto https
    }
  '';
}
