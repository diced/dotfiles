{
  config,
  lib,
  pkgs,
  ...
}:

let
  inherit (config.programs) hyprlock wlogout waybar;
  inherit (config.services) swaync;

  workspaceBindings = lib.concatMap (
    workspace:
    let
      key = if workspace == 10 then "0" else toString workspace;
    in
    [
      "$mod, ${key}, workspace, ${toString workspace}"
      "$mod shift, ${key}, movetoworkspace, ${toString workspace}"
    ]
  ) (lib.range 1 10);
in
{
  home.packages = with pkgs; [
    alacritty
    font-awesome

    grim
    slurp
    hyprshot
    wl-clipboard
    ydotool

    ffmpeg
    wf-recorder

    nautilus
  ];

  wayland.windowManager.hyprland = {
    enable = true;
    package = null;
    portalPackage = null;
    configType = "hyprlang";

    settings = {
      "$mod" = "SUPER";
      bind = [
        "$mod, Return, exec, alacritty"
        "$mod, W, killactive,"

        "$mod, left, movefocus, l"
        "$mod, right, movefocus, r"
        "$mod, up, movefocus, u"
        "$mod, down, movefocus, d"
        "$mod, S, togglefloating,"

        ", print, exec, hyprshot -m region"
        "ctrl, print, exec, hyprshot -m window -m active"
        "ctrl shift, print, exec, hyprshot -m output"

        "ALT, Tab, cyclenext, hist"
        "ALT SHIFT, Tab, cyclenext, prev hist"

        ",XF86MonBrightnessUp, exec, brillo -q -u 300000 -A 5"
        ",XF86MonBrightnessDown, exec, brillo -q -u 300000 -U 5"

        ",XF86AudioRaiseVolume, exec, wpctl set-volume @DEFAULT_SINK@ 2%+"
        ",XF86AudioLowerVolume, exec, wpctl set-volume @DEFAULT_SINK@ 2%-"
        ",XF86AudioMute, exec, wpctl set-mute @DEFAULT_SINK@ toggle"
      ]
      ++ workspaceBindings
      ++ lib.optional wlogout.enable "$mod, E, exec, wlogout"
      ++ lib.optional hyprlock.enable "$mod, L, exec, hyprlock";

      bindm = [
        "$mod, mouse:272, movewindow"
        "$mod, mouse:273, resizewindow"
      ];

      layerrule = [
        "blur on, match:namespace gtk-layer-shell"
      ]
      ++ lib.optional waybar.enable "blur on, match:namespace waybar"
      ++ lib.optional wlogout.enable "blur on, match:namespace logout_dialog"
      ++ lib.optionals swaync.enable [
        "blur on, ignore_alpha 0.5, match:namespace swaync-control-center"
        "blur on, ignore_alpha 0.5, match:namespace swaync-notification-window"
      ];

      exec-once = [
        "gsettings set org.gnome.desktop.interface cursor-theme Adwaita"
        "hyprctl setcursor Adwaita 24"
        "gsettings set org.gnome.desktop.interface gtk-theme adw-gtk3"
      ]
      ++ lib.optional waybar.enable "waybar";

      env = [
        "XDG_CURRENT_DESKTOP, Hyprland"
        "XDG_SESSION_TYPE, wayland"
        "XDG_SESSION_DESKTOP, Hyprland"
        "GDK_BACKEND, wayland, x11"
        "QT_QPA_PLATFORM, wayland;xcb"
        "HYPRCURSOR_THEME, Adwaita"
        "HYPRCURSOR_SIZE, 24"
      ];

      input = {
        kb_layout = "us";

        follow_mouse = 2;
        sensitivity = 0;
        touchpad = {
          natural_scroll = true;
        };
      };

      general = {
        gaps_in = 0;
        gaps_out = 0;
        border_size = 1;

        layout = "dwindle";

        "col.active_border" = "rgb(2052a9)";
        "col.inactive_border" = "rgb(000000)";
      };

      gesture = [ "3, horizontal, workspace" ];

      decoration = {
        rounding = 1;
        blur = {
          enabled = true;
          size = 5;
          passes = 3;
          new_optimizations = true;
          ignore_opacity = false;
        };
        shadow = {
          enabled = true;
          range = 4;
          color = "rgba(1a1a1aee)";
        };
      };

      animations = {
        bezier = [
          "curve, 0.22, 1, 0.36, 1"
        ];

        animation = [
          "windows, 1, 6, curve, popin 10%"
          "windowsOut, 1, 6, default, popin 80%"
          "border, 1, 10, default"
          "fade, 1, 7, default"
          "workspaces, 1, 4, default"
        ];
      };

      misc = {
        focus_on_activate = true;
        disable_hyprland_logo = true;
        mouse_move_enables_dpms = true;
      };

      windowrule = [
        "tag +file-manager, match:class ^(org.gnome.Nautilus)$"
        "tag +terminal, match:class ^(com.mitchellh.ghostty)$"
        "tag +browser, match:class ^(Brave-browser(-beta|-dev|-unstable)?)$"
        "tag +browser, match:class ^([Ff]irefox|org.mozilla.firefox|[Ff]irefox-esr)$"
        "tag +editor, match:class ^(VSCode|code-url-handler)$"
        "tag +settings, match:class ^(gnome-disks|wihotspot(-gui)?)$"
        "tag +settings, match:class ^(file-roller|org.gnome.FileRoller)$"
        "tag +settings, match:class ^(nm-applet|nm-connection-editor|blueman-manager)$"
        "tag +settings, match:class ^(pavucontrol|org.pulseaudio.pavucontrol|com.saivert.pwvucontrol)$"
        "tag +settings, match:class ^(nwg-look|qt5ct|qt6ct|[Yy]ad)$"
        "tag +settings, match:class (xdg-desktop-portal-gtk)"
        "tag +settings, match:class (org.gnome.Settings)"

        "float on, match:title ^(Picture-in-Picture)$"
        "move (monitor_w*0.72) (monitor_h*0.07), match:title ^(Picture-in-Picture)$"
        "pin on, match:title ^(Picture-in-Picture)$"
        "keep_aspect_ratio on, match:title ^(Picture-in-Picture)$"

        "float on, match:tag settings*"
        "float on, match:initial_title (Add Folder to Workspace)"
        "float on, match:initial_title (Open Files)"
        "float on, match:initial_title (wants to save)"

        "size (monitor_w*0.7) (monitor_h*0.6), match:initial_title (Open Files)"
      ];
    };
  };

  home.sessionVariables.NIXOS_OZONE_WL = "1";
}
