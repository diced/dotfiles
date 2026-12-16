{
  config,
  lib,
  user,
  inputs,
  isDarwin,
  ...
}:
{
  options.diced.programs.nix-index.enable = lib.mkEnableOption "nix-index";

  config = lib.mkIf config.diced.programs.nix-index.enable {
    home-manager.users.${user} = {
      imports = [ inputs.nix-index-database.homeModules.nix-index ];
      programs.nix-index.enableZshIntegration = !isDarwin;
    };
  };
}
