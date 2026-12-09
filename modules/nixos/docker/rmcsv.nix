{ dataDir }:
{ config, pkgs, ... }:

{
  sops.secrets."services/rmcsv/provision_token_v2" = {
    restartUnits = [ "arion-rmcsv.service" ];
  };

  virtualisation.arion.projects.rmcsv.settings.services.sync = {
    out.service.init = true;
    service = {
      image = "ghcr.io/diced/rmcsv:latest";
      restart = "unless-stopped";
      user = "10001:10001";
      ports = [ "127.0.0.1:3050:8081" ];
      volumes = [
        "${dataDir}/data:/data"
        "/run/rmcsv-v2/provision.token:/run/secrets/rmcsv_provision:ro"
      ];
      environment = {
        RMCSV_LISTEN = ":8081";
        RMCSV_BEHIND_PROXY = "true";
        RMCSV_DATA = "/data";
        RMCSV_PROVISION_FILE = "/run/secrets/rmcsv_provision";
        RMCSV_SITE_DIR = "/www";
      };
      read_only = true;
      security_opt = [ "no-new-privileges:true" ];
      capabilities.ALL = false;
    };
  };

  systemd.services.arion-rmcsv = {
    after = [ "iscsi-oracle-login.service" ];
    requires = [ "iscsi-oracle-login.service" ];
    serviceConfig = {
      RuntimeDirectory = "rmcsv-v2";
      RuntimeDirectoryMode = "0700";
    };
    preStart = ''
      ${pkgs.coreutils}/bin/install -d -m 0700 -o 10001 -g 10001 ${dataDir}/data
      ${pkgs.coreutils}/bin/install -m 0400 -o 10001 -g 10001 \
        ${config.sops.secrets."services/rmcsv/provision_token_v2".path} \
        /run/rmcsv-v2/provision.token
    '';
  };

  services.caddy.virtualHosts."http://rm.diced.sh" = {
    logFormat = null;
    extraConfig = ''
      reverse_proxy 127.0.0.1:3050 {
        header_up X-Forwarded-Proto https
      }
    '';
  };
}
