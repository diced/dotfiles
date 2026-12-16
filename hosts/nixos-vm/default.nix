{
  diced = {
    programs = {
      ghostty.enable = true;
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

    desktops = {
      gnome = {
        enable = true;
        minimal = true;
      };
      hyprland = {
        enable = true;
        hypridle.enable = true;
        hyprlock.enable = true;
        hyprpaper.enable = true;
        swaync.enable = true;
        udiskie.enable = true;
        waybar.enable = true;
        wlogout.enable = true;
      };
    };
    hardware.vmware.enable = true;
    services.openssh.enable = true;
  };

  system.stateVersion = "26.05";
}
