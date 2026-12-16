{
  config,
  lib,
  user,
  host,
  ...
}:
{
  options.diced.programs.ssh.enable = lib.mkEnableOption "the SSH client";

  config = lib.mkIf config.diced.programs.ssh.enable {
    home-manager.users.${user} =
      { config, lib, ... }:
      let
        home = config.home.homeDirectory;
      in
      {
        programs.ssh = {
          enable = true;
          enableDefaultConfig = false;

          settings = {
            "sandbox" = {
              hostname = "sandbox";
              user = "codex";
            };

            "*" = lib.mkIf (host == "macbook-pro") {
              addKeysToAgent = true;
              useKeychain = true;
              identityFile = "${home}/.ssh/macbook_pro";
            };

            "github.com" = {
              hostname = "github.com";
              identityFile = "${home}/.ssh/github";
              identitiesOnly = true;
            };
            "github-edu" = {
              hostname = "github.com";
              identityFile = "${home}/.ssh/github_edu";
              identitiesOnly = true;
            };
          };
        };
      };
  };
}
