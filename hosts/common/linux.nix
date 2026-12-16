{
  constants,
  host,
  importModules,
  lib,
  user,
  ...
}:
{
  imports = importModules ../../modules/services;

  networking.hostName = host;
  time.timeZone = constants.timeZone;
  i18n = {
    defaultLocale = constants.locale;
    extraLocaleSettings = lib.genAttrs [
      "LC_ADDRESS"
      "LC_IDENTIFICATION"
      "LC_MEASUREMENT"
      "LC_MONETARY"
      "LC_NAME"
      "LC_NUMERIC"
      "LC_PAPER"
      "LC_TELEPHONE"
      "LC_TIME"
    ] (_: constants.locale);
  };

  users.users.${user} = {
    isNormalUser = true;
    description = user;
    extraGroups = [ "wheel" ];
  };
}
