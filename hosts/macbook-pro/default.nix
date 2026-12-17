{ user, ... }:
{
  nixpkgs.hostPlatform = "aarch64-darwin";
  diced = {
    programs = {
      deploy.enable = true;
      ghostty.enable = true;
      git = {
        enable = true;
        systemWide = true;
      };
      gpg.enable = true;
      mpv.enable = true;
      neovim.enable = true;
      nh.enable = true;
      nix-index.enable = true;
      ssh.enable = true;
      switch.enable = true;
      codex.enable = true;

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

    darwin = {
      dock.enable = true;
      finder.enable = true;
      linux-builder.enable = true;
      touchid.enable = true;
    };
  };

  home-manager.users.${user}.home.sessionVariables.LC_ALL = "";

  system.defaults.NSGlobalDomain = {
    KeyRepeat = 2;
    InitialKeyRepeat = 15;
  };

  system.stateVersion = 6;
}
