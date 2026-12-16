{ constants, user, ... }:
{
  diced = {
    programs = {
      ghostty.enable = true;
      git.enable = true;
      gpg.enable = true;
      heroic.enable = true;
      neovim.enable = true;
      nh.enable = true;
      nix-index.enable = true;
      ssh.enable = true;
      steam.enable = true;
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

    desktops.gnome.enable = true;

    hardware.nvidia.enable = true;

    services.tailscale = {
      enable = true;
      operator = true;
    };
  };

  nixpkgs.config.allowUnfree = true;
  nix.gc = {
    automatic = true;
    options = "--delete-older-than 7d";
  };

  networking.networkmanager.enable = true;
  users.users.${user}.openssh.authorizedKeys.keys = constants.authorizedKeys;

  services = {
    printing.enable = true;
    pipewire.alsa.enable = true;
    thermald.enable = true;
  };

  system.stateVersion = "25.11";
}
