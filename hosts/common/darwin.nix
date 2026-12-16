{
  inputs,
  importModules,
  user,
  ...
}:
{
  imports = [
    inputs.nix-homebrew.darwinModules.nix-homebrew
  ]
  ++ importModules ../../modules/darwin;

  nixpkgs.config.allowUnfree = true;
  nix-homebrew = {
    inherit user;
    enable = true;
    enableRosetta = true;
  };

  users.users.${user} = {
    name = user;
    home = "/Users/${user}";
  };
  system.primaryUser = user;

  nix = {
    channel.enable = false;
    gc = {
      automatic = true;
      interval = {
        Weekday = 0;
        Hour = 0;
        Minute = 0;
      };
      options = "--delete-older-than 15d";
    };
  };
}
