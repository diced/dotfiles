{ config, lib, ... }:
{
  options.diced.darwin.dock.enable = lib.mkEnableOption "custom Dock settings";

  config = lib.mkIf config.diced.darwin.dock.enable {
    system.defaults.dock = {
      autohide = true;
      autohide-delay = 0.1;
      autohide-time-modifier = 0.4;

      show-recents = true;

      tilesize = 50;

      persistent-apps = [
        "/System/Applications/System Settings.app"
        "/System/Applications/Utilities/Activity Monitor.app"
        "/System/Applications/Calendar.app"
        "/Applications/Helium.app"
        "/Applications/Spotify.app"
        "/System/Applications/Mail.app"
        "/System/Applications/Phone.app"
        "/System/Applications/Messages.app"
        "/Applications/Discord.app"
        "/Applications/Slack.app"
        "/Applications/Ghostty.app"
        "/Applications/TickTick.app"
        "/System/Applications/iPhone Mirroring.app"
        "/Applications/MPVFin.app"
        "/Applications/ChatGPT.app"
        "/Applications/VMware Fusion.app"
      ];
    };
  };
}
