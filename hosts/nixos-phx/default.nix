{ constants, ... }:
{
  diced = {
    programs = {
      git = {
        enable = true;
        systemWide = true;
      };
      gpg.enable = true;
      nh.enable = true;
      nix-index.enable = true;
      ssh.enable = true;
      switch.enable = true;

      terminal = {
        bash.enable = true;
        direnv.enable = true;
        eza.enable = true;
        fastfetch.enable = true;
        fzf.enable = true;
        powerlevel10k.enable = true;
        ripgrep.enable = true;
        tealdeer.enable = true;
        zoxide.enable = true;
        zsh.enable = true;
      };
    };

    services = {
      caddy.enable = true;
      iscsi.enable = true;
      openssh.enable = true;
      tailscale.enable = true;
    };

    docker = {
      spotify.enable = true;
      umami.enable = true;
      komodo.enable = true;
      weblate.enable = true;
      zipline = {
        enable = true;
        dataDir = "/block/zipline4";
      };
    };
  };

  services.caddy.virtualHosts."http://zipline.${constants.domain}".extraConfig =
    "reverse_proxy 127.0.0.1:3000";

  system.stateVersion = "26.05";
}
