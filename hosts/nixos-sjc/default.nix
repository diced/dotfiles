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
      kanidm.enable = true;
      openssh.enable = true;
      tailscale.enable = true;
    };

    docker = {
      vaultwarden.enable = true;
      stalwart.enable = true;
      wakapi.enable = true;
      rmcsv = {
        enable = true;
        dataDir = "/block/rmcsv-v2";
      };
    };
  };

  system.stateVersion = "26.05";
}
