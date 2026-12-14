{
  config,
  pkgs,
  ...
}: {
  stylix.targets.rofi.enable = false;
  # stylix.targets.lookapp.enable = false;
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
  ];
}
