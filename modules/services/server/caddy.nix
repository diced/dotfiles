{
  config,
  constants,
  lib,
  user,
  ...
}:
let
  dnsCertificate = domain: wildcard: {
    inherit domain;
    extraDomainNames = [ wildcard ];
    dnsProvider = "cloudflare";
    dnsResolver = "1.1.1.1:53";
    dnsPropagationCheck = true;
    environmentFile = config.sops.templates."acme-cloudflare.env".path;
  };
in
{
  options.diced.services.caddy.enable = lib.mkEnableOption "Caddy";

  config = lib.mkIf config.diced.services.caddy.enable {
    users.users.${user}.extraGroups = [
      "acme"
      "caddy"
    ];

    services.caddy.enable = true;

    networking.firewall.allowedTCPPorts = [
      80
      443
    ];

    sops = {
      secrets."services/cf/challenge" = { };
      templates."acme-cloudflare.env".content = ''
        CLOUDFLARE_DNS_API_TOKEN=${config.sops.placeholder."services/cf/challenge"}
      '';
    };

    security.acme = {
      acceptTerms = true;
      defaults = {
        email = "cert@${constants.domain}";
        group = "caddy";
      };

      certs = {
        phx-diced-sh = dnsCertificate "phx.${constants.domain}" "*.phx.${constants.domain}";
        sjc-diced-sh = dnsCertificate "sjc.${constants.domain}" "*.sjc.${constants.domain}";
        diced-sh = dnsCertificate "*.${constants.domain}" "*.${constants.domain}";
      };
    };
  };
}
