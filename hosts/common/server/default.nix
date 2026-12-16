{
  config,
  constants,
  host,
  inputs,
  importModules,
  lib,
  pkgs,
  user,
  ...
}:
{
  imports = [
    inputs.disko.nixosModules.disko
    inputs.arion.nixosModules.arion
    inputs.sops.nixosModules.sops
    ./disko.nix
    ./arion.nix
  ]
  ++ importModules ../../../modules/docker
  ++ importModules ../../../modules/services/server;

  assertions = [
    {
      assertion = config.services.caddy.virtualHosts == { } || config.services.caddy.enable;
      message = "Configured virtual hosts require Caddy.";
    }
  ];

  sops = {
    defaultSopsFile = ../../../secrets/${host}.yaml;
    age = {
      sshKeyPaths = [ "/etc/ssh/ssh_host_ed25519_key" ];
      keyFile = "/var/lib/sops-nix/key.txt";
      generateKey = true;
    };
  };

  nixpkgs.config.allowUnfree = true;
  nix = {
    settings = {
      extra-substituters = [ "https://nix-community.cachix.org" ];
      extra-trusted-public-keys = [
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      ];
    };
    gc = {
      automatic = true;
      options = "--delete-older-than 30d";
    };
  };

  users.users.${user} = {
    extraGroups = lib.optional config.virtualisation.docker.enable "docker";
    openssh.authorizedKeys.keys = constants.authorizedKeys;
  };

  boot = {
    loader.grub = {
      efiSupport = true;
      efiInstallAsRemovable = true;
    };
    kernelPackages = pkgs.linuxPackages_6_18;
  };

  security.sudo.extraRules = [
    {
      groups = [ "wheel" ];
      commands = [
        {
          command = "ALL";
          options = [ "NOPASSWD" ];
        }
      ];
    }
  ];

  environment.systemPackages = with pkgs; [
    curl
    htop
    neovim
  ];
  home-manager.users.${user}.home.sessionVariables.EDITOR = lib.mkDefault "${pkgs.neovim}/bin/nvim";
}
