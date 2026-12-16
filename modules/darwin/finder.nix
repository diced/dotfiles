{ config, lib, ... }:
{
  options.diced.darwin.finder.enable = lib.mkEnableOption "custom Finder settings";

  config = lib.mkIf config.diced.darwin.finder.enable {
    system.defaults = {
      NSGlobalDomain = {
        AppleShowAllFiles = true;
        AppleShowAllExtensions = true;
      };
      finder = {
        AppleShowAllFiles = true;
        ShowPathbar = true;
      };
    };
  };
}
