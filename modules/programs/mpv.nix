{
  config,
  lib,
  pkgs,
  user,
  isDarwin,
  ...
}:
let
  subtitles = {
    sub-font-size = if isDarwin then 40 else 50;
    sub-margin-y = 70;
    sub-color = "#FFFFFFFF";
    sub-outline-color = "#000000";
    sub-outline-size = 6;
  };
in
{
  options.diced.programs.mpv.enable = lib.mkEnableOption "mpv";

  config = lib.mkIf config.diced.programs.mpv.enable (
    {
      home-manager.users.${user} = { lib, ... }: {
        programs.mpv = lib.mkIf (!isDarwin) {
          enable = true;
          config = subtitles;
        };

        home = lib.mkIf isDarwin {
          packages = [ pkgs.duti ];

          file.".config/mpv/mpv.conf".text = lib.generators.toKeyValue {
            mkKeyValue =
              key: value: "${key}=" + (if builtins.isString value then "'${value}'" else toString value);
          } subtitles;

          file.".config/duti/video.defaults".text = ''
            com.colliderli.iina mkv all
            com.colliderli.iina mp4 all
            com.colliderli.iina mov all
            com.colliderli.iina avi all
          '';

          activation.setDefaultVideoApp = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
            run ${pkgs.duti}/bin/duti ~/.config/duti/video.defaults
          '';
        };
      };
    }
    // lib.optionalAttrs isDarwin {
      homebrew.casks = [ "iina" ];
    }
  );
}
