{
  importModules,
  user,
  ...
}:
{
  imports = importModules ../../modules/programs ++ importModules ../../modules/programs/terminal;

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "hm-backup";

    users.${user} = {
      home.stateVersion = "26.05";
      news.display = "silent";
    };
  };

  nix.settings = {
    experimental-features = "nix-command flakes";
    trusted-users = [
      "@admin"
      user
    ];
  };
}
