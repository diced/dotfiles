{
  config,
  lib,
  pkgs,
  ...
}:

let
  projects = config.virtualisation.arion.projects;

  onBlock =
    name: _:
    let
      path = config.diced.docker.${name}.dataDir or "";
    in
    path == "/block" || lib.hasPrefix "/block/" path;

  blockServices = lib.mapAttrsToList (_: project: project.serviceName) (
    lib.filterAttrs onBlock projects
  );
  storage = [ "iscsi-oracle-login.service" ];

  ad = pkgs.writeShellApplication {
    name = "ad";
    text = ''
      if [[ $# == 0 ]]; then
        echo "Available Arion services:"
        printf '  - %s\n' ${lib.escapeShellArgs (builtins.attrNames projects)}
        echo "Usage: ad <service> <pull|start|stop|restart>"
        exit 0
      fi

      case "$1" in
        ${lib.concatMapAttrsStringSep "\n" (name: project: ''
          ${lib.escapeShellArg name})
            service=${lib.escapeShellArg project.serviceName}
            compose=${lib.escapeShellArg project.settings.out.dockerComposeYaml}
            ;;
        '') projects}
        *) echo "Unknown service: $1" >&2; exit 1 ;;
      esac

      case "''${2:-}" in
        pull) exec sudo docker compose -f "$compose" pull ;;
        start|stop|restart) exec sudo systemctl "$2" "$service" ;;
        *) echo "Usage: ad <service> <pull|start|stop|restart>" >&2; exit 1 ;;
      esac
    '';
  };
in
{
  config = lib.mkIf (projects != { }) {
    virtualisation.arion.backend = lib.mkDefault "docker";
    environment.systemPackages = [ ad ];

    assertions = [
      {
        assertion = blockServices == [ ] || config.diced.services.iscsi.enable;
        message = "Apps using /block require diced.services.iscsi.enable.";
      }
    ];
    systemd.services =
      lib.genAttrs (lib.optional (blockServices != [ ]) "docker" ++ blockServices)
        (_: {
          after = storage;
          requires = storage;
        });
  };
}
