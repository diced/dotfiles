{ dataDir }:
{ config, pkgs, ... }:

{
  sops.secrets."services/rmcsv/master_key" = {
    restartUnits = [ "arion-rmcsv.service" ];
  };

  virtualisation.arion.projects.rmcsv.settings.services.sync = {
    out.service.init = true;
    service = {
      # Save the running v1 image under this local tag before pulling v2.
      image = "rmcsv-v1:rollback";
      restart = "unless-stopped";
      user = "10001:10001";
      ports = [ "127.0.0.1:3050:8000" ];
      volumes = [
        "${dataDir}/data:/data"
        "/run/rmcsv/master.key:/run/secrets/rmcsv_master:ro"
      ];
      environment = {
        PUBLIC_URL = "https://rm.diced.sh";
        MASTER_KEY_FILE = "/run/secrets/rmcsv_master";
        SYNC_DATA_DIR = "/data";
        MAX_ARCHIVE_MB = "512";
        RENDER_TMPFS = "/work";
      };
      read_only = true;
      tmpfs = [
        "/tmp:rw,nosuid,nodev,noexec,mode=1777"
        "/work:rw,nosuid,nodev,noexec,uid=10001,gid=10001,mode=0700,size=768m"
      ];
      security_opt = [ "no-new-privileges:true" ];
      capabilities.ALL = false;
    };
  };

  systemd.services.arion-rmcsv = {
    after = [ "iscsi-oracle-login.service" ];
    requires = [ "iscsi-oracle-login.service" ];
    serviceConfig = {
      RuntimeDirectory = "rmcsv";
      RuntimeDirectoryMode = "0700";
    };
    preStart = ''
      ${pkgs.coreutils}/bin/install -d -m 0700 -o 10001 -g 10001 ${dataDir}/data
      umask 077
      ${pkgs.coreutils}/bin/base64 --decode \
        ${config.sops.secrets."services/rmcsv/master_key".path} > /run/rmcsv/master.key
      if [ "$(${pkgs.coreutils}/bin/wc -c < /run/rmcsv/master.key)" -ne 32 ]; then
        echo "rmcsv master key must decode to exactly 32 bytes" >&2
        exit 1
      fi
      ${pkgs.coreutils}/bin/chown 10001:10001 /run/rmcsv/master.key
      ${pkgs.coreutils}/bin/chmod 0400 /run/rmcsv/master.key
    '';
  };

  services.caddy.virtualHosts."http://rm.diced.sh" = {
    logFormat = null;
    extraConfig = ''
      reverse_proxy 127.0.0.1:3050 {
        header_up X-Forwarded-Proto https
        flush_interval -1
      }
    '';
  };
}
