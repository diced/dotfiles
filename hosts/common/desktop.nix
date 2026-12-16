{
  importModules,
  pkgs,
  user,
  ...
}:
{
  imports =
    importModules ../../modules/desktops
    ++ importModules ../../modules/hardware
    ++ importModules ../../modules/programs/desktop;

  boot.loader = {
    systemd-boot.enable = true;
    efi.canTouchEfiVariables = true;
  };

  users.users.${user}.extraGroups = [ "networkmanager" ];
  security.rtkit.enable = true;
  services = {
    pipewire = {
      enable = true;
      pulse.enable = true;
    };
    xserver.xkb.layout = "us";
  };
  fonts.packages = with pkgs; [
    noto-fonts
    jetbrains-mono
    nerd-fonts.jetbrains-mono
    cantarell-fonts
  ];
}
