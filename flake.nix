{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixpkgs-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/nix-darwin-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-homebrew.url = "github:zhaofengli/nix-homebrew";

    nvf = {
      url = "github:notashelf/nvf/main";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };

    codex-cli-nix = {
      url = "github:sadjow/codex-cli-nix";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    arion = {
      url = "github:hercules-ci/arion";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    sops = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      nixpkgs-unstable,
      nix-darwin,
      home-manager,
      nvf,
      ...
    }@inputs:
    let
      inherit (nixpkgs) lib;
      constants = import ./lib/constants.nix;
      hosts = import ./hosts;
      listModules = import ./lib/listModules.nix lib;
      importModules = directory: lib.attrValues (listModules directory);
      profiles = listModules ./hosts/common;

      forAllSystems = lib.genAttrs [
        "aarch64-darwin"
        "aarch64-linux"
        "x86_64-linux"
      ];
      mkHost =
        host: profile:
        let
          isDarwin = profile == "darwin";
          build = if isDarwin then nix-darwin.lib.darwinSystem else lib.nixosSystem;
          hm = if isDarwin then home-manager.darwinModules else home-manager.nixosModules;
        in
        build {
          specialArgs = {
            inherit
              inputs
              constants
              host
              isDarwin
              importModules
              ;
            inherit (constants) user;
          };
          modules = [
            hm.home-manager
            ./pkgs
            profiles.base
            profiles.${profile}
            ./hosts/${host}
          ]
          ++ lib.optional (!isDarwin) profiles.linux
          ++ importModules ./hosts/${host};
        };
    in
    {
      darwinConfigurations = lib.mapAttrs mkHost (
        lib.filterAttrs (_: profile: profile == "darwin") hosts
      );
      nixosConfigurations = lib.mapAttrs mkHost (lib.filterAttrs (_: profile: profile != "darwin") hosts);

      checks = forAllSystems (
        system:
        lib.mapAttrs (_: host: host.system) (
          lib.filterAttrs (_: host: host.pkgs.stdenv.hostPlatform.system == system) self.darwinConfigurations
        )
      );

      formatter = forAllSystems (system: nixpkgs.legacyPackages.${system}.nixfmt);
      packages = forAllSystems (system: {
        neovim =
          (nvf.lib.neovimConfiguration {
            pkgs = import nixpkgs-unstable {
              inherit system;
              config.allowUnfree = true;
            };
            modules = [ ./pkgs/neovim ];
          }).neovim;
      });
    };
}
