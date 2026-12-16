{
  config,
  constants,
  lib,
  ...
}:
let
  cfg = config.diced.docker.spotify;
in
{
  options.diced.docker.spotify = {
    enable = lib.mkEnableOption "Your Spotify";
    dataDir = lib.mkOption {
      type = lib.types.externalPath;
      default = "/block/spotify";
      description = "Persistent data directory for spotify.";
    };
  };

  config = lib.mkIf cfg.enable {
    sops = {
      secrets = {
        "services/spotify/public" = { };
        "services/spotify/secret" = { };
      };

      templates."services.spotify.env".content = ''
        SPOTIFY_PUBLIC=${config.sops.placeholder."services/spotify/public"}
        SPOTIFY_SECRET=${config.sops.placeholder."services/spotify/secret"}
        API_ENDPOINT="https://spotify-srv.phx.${constants.domain}"
        CLIENT_ENDPOINT="https://spotify.phx.${constants.domain}"
      '';
    };

    virtualisation.arion.projects.spotify.settings = {
      services = {
        server = {
          service = {
            image = "yooooomi/your_spotify_server:latest";
            restart = "always";
            ports = [ "8080:8080" ];
            depends_on = [ "mongo" ];
            env_file = [
              config.sops.templates."services.spotify.env".path
            ];
          };
        };

        web = {
          service = {
            image = "yooooomi/your_spotify_client:latest";
            restart = "always";
            ports = [ "3004:3000" ];
            env_file = [
              config.sops.templates."services.spotify.env".path
            ];
          };
        };

        mongo = {
          service = {
            image = "mongo:6";
            volumes = [
              "${cfg.dataDir}/your_spotify_db:/data/db"
            ];
          };
        };
      };
    };

    services.caddy.virtualHosts = {
      "spotify-srv.phx.${constants.domain}" = {
        useACMEHost = "phx-diced-sh";
        extraConfig = "reverse_proxy 127.0.0.1:8080";
      };
      "spotify.phx.${constants.domain}" = {
        useACMEHost = "phx-diced-sh";
        extraConfig = "reverse_proxy 127.0.0.1:3004";
      };
    };
  };
}
