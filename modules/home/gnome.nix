{
  pkgs,
  lib,
  config,
  ...
}:
lib.mkIf (!pkgs.stdenv.hostPlatform.isDarwin) {
  home.packages = [ pkgs.gnomeExtensions.blur-my-shell ];

  # GNOME Shell only discovers extensions under /usr/share/gnome-shell/extensions
  # (apt-installed, e.g. ding/ubuntu-dock/tiling-assistant) or
  # ~/.local/share/gnome-shell/extensions. A Nix-installed package alone sits
  # in the profile and is invisible to the shell, so it must be symlinked in.
  home.file."${config.xdg.dataHome}/gnome-shell/extensions/blur-my-shell@aunetx".source =
    "${pkgs.gnomeExtensions.blur-my-shell}/share/gnome-shell/extensions/blur-my-shell@aunetx";

  dconf.settings = {
    "org/gnome/desktop/interface" = {
      accent-color = "slate";
      color-scheme = "prefer-dark";
      gtk-theme = "Yaru-sage-dark";
      icon-theme = "Yaru-sage-dark";
    };

    "org/gnome/desktop/peripherals/mouse" = {
      accel-profile = "flat";
      speed = 0.34188034188034178;
    };
    "org/gnome/desktop/peripherals/touchpad".two-finger-scrolling-enabled = true;

    "org/gnome/desktop/input-sources" = {
      sources = with lib.hm.gvariant; [
        (mkTuple [
          "xkb"
          "us"
        ])
        (mkTuple [
          "xkb"
          "us+alt-intl"
        ])
      ];
      xkb-options = [ "grp_led:scroll" ];
    };

    "org/gnome/mutter".workspaces-only-on-primary = false;

    "org/gnome/shell" = {
      enabled-extensions = [
        "ding@rastersoft.com"
        "ubuntu-dock@ubuntu.com"
        "tiling-assistant@ubuntu.com"
        "blur-my-shell@aunetx"
      ];
      favorite-apps = [
        "org.gnome.Nautilus.desktop"
        "org.wezfurlong.wezterm.desktop"
        "firefox_firefox.desktop"
      ];
    };
    "org/gnome/shell/app-switcher".current-workspace-only = true;

    "org/gnome/shell/extensions/dash-to-dock" = {
      background-opacity = 0.8;
      dash-max-icon-size = 48;
      dock-fixed = false;
      dock-position = "BOTTOM";
      extend-height = false;
      height-fraction = 0.9;
      intellihide-mode = "ALL_WINDOWS";
      isolate-workspaces = true;
      multi-monitor = true;
      preferred-monitor = -2;
      preferred-monitor-by-connector = "HDMI-1";
      require-pressure-to-show = false;
      show-dock-urgent-notify = false;
    };
    "org/gnome/shell/extensions/ding" = {
      check-x11wayland = true;
      icon-size = "standard";
      show-home = false;
    };
    "org/gnome/shell/extensions/tiling-assistant" = {
      focus-hint-color = "rgb(203,67,20)";
      tiling-popup-all-workspace = false;
    };
    "org/gnome/shell/extensions/blur-my-shell/applications" = {
      blur = true;
      # Matched against the window's WM_CLASS (get_wm_class()), not the
      # .desktop id — confirmed via StartupWMClass in wezterm's .desktop file.
      whitelist = [ "org.wezfurlong.wezterm" ];
      # Without this, the extension makes the focused window opaque and hides
      # the blur, only showing it once the window loses focus.
      dynamic-opacity = false;
    };

    "org/gnome/settings-daemon/plugins/media-keys".custom-keybindings = [
      "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/"
    ];
    "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0" = {
      binding = "<Control><Alt>t";
      command = "wezterm";
      name = "Launch WezTerm";
    };
  };
}
