{
  config,
  pkgs,
  lib,
  ...
}: {
  stylix.targets.rofi.enable = false;
  stylix.targets.kde.enable = true;
  # stylix.targets.lookapp.enable = false;
  # qt.platformTheme.name = lib.mkForce "kde";
  # qt.style.name = lib.mkForce "breeze";
  home = {
    username = "steles33";
    homeDirectory = "/home/steles33";
    stateVersion = "26.05";
    packages = with pkgs; [
      firefox
      thunderbird
      signal-desktop
      cryptomator
      vorta
      borgbackup
      freefilesync
      meld
      wl-clipboard
      grim
      slurp
      swappy
      swaynotificationcenter
      networkmanagerapplet
      pwvucontrol
      blueman
      xfce4-appfinder
      # syncthing
    ];
  };
  home.activation.resetOkularUi = lib.hm.dag.entryAfter ["writeBoundary"] ''
    marker="${config.xdg.stateHome}/okular-ui-reset-v1"
    ui_dir="${config.xdg.dataHome}/kxmlgui5/okular"

    if [ ! -e "$marker" ]; then
      if [ -e "$ui_dir" ]; then
        mv "$ui_dir" "$ui_dir.backup-$(date +%Y%m%d%H%M%S)" || exit 1
      fi
      mkdir -p "$(dirname "$marker")"
      touch "$marker"
    fi
  '';
  xdg.configFile."kdeglobals".text = ''
    [Icons]
    Theme=Gruvbox-Plus-Dark
  '';

  imports = [
    ./modules/home/wm/sway.nix
    ./modules/home/wm/swaylock.nix
    ./modules/home/wm/swayidle.nix
    ./modules/home/wm/waybar.nix
    ./modules/home/theme/wallpaper.nix
    ./modules/home/shell/fish.nix
    ./modules/home/apps/foot.nix
    ./modules/home/apps/fuzzel.nix
    ./modules/home/apps/vscodium.nix
    ./modules/home/apps/keepassxc.nix
    ./modules/home/apps/mc.nix
    ./modules/home/apps/solaar.nix
    ./modules/home/apps/user_directories.nix
    ./modules/home/apps/fastfetch.nix
    ./modules/home/apps/virtualization.nix
    ./modules/home/apps/git.nix
    ./modules/home/apps/mpd_ncmpcpp.nix
    ./modules/home/apps/btop.nix
    ./modules/home/apps/calibre.nix
    # ./modules/home/apps/dolphin-theme.nix
  ];
}
