{
  config,
  pkgs,
  lib,
  ...
}: {
  imports = [
    ../../hosts/m920q/hardware-configuration.nix
    ../../modules/system/hardware-tweaks.nix
    ../../modules/system/stylix.nix
    ../../modules/system/syncthing.nix
    ../../modules/system/printer.nix
  ];

  boot = {
    loader = {
      systemd-boot = {
        enable = true;
        graceful = true;
        configurationLimit = 5;
      };
      efi.canTouchEfiVariables = true;
      timeout = 3;
    };
    plymouth = {
      enable = true;
      extraConfig = ''
        [Daemon]
        ShowDelay=5
      '';
    };
    consoleLogLevel = 3;
    # initrd.verbose = false;
    kernelPackages = pkgs.linuxPackages_latest;
    kernelParams = ["quiet" "rd.udev.log_level=3" "rd.systemd.show_status=auto"];
  };

  networking = {
    hostName = "m920q";
    networkmanager.enable = true;
    firewall = {
      enable = true;
      allowedTCPPorts = [22000 8384];
      allowedUDPPorts = [22000];
    };
  };

  time.timeZone = "Europe/Berlin";

  i18n = {
    defaultLocale = "en_US.UTF-8";
    extraLocaleSettings = {
      LC_ADDRESS = "de_DE.UTF-8";
      LC_IDENTIFICATION = "de_DE.UTF-8";
      LC_MEASUREMENT = "de_DE.UTF-8";
      LC_MONETARY = "de_DE.UTF-8";
      LC_NAME = "de_DE.UTF-8";
      LC_NUMERIC = "de_DE.UTF-8";
      LC_PAPER = "de_DE.UTF-8";
      LC_TELEPHONE = "de_DE.UTF-8";
      LC_TIME = "de_DE.UTF-8";
    };
  };

  console.keyMap = "de-latin1-nodeadkeys";

  users.users.steles33 = {
    isNormalUser = true;
    description = "steles33";
    extraGroups = ["networkmanager" "wheel" "libvirtd"];
    shell = pkgs.fish;
  };

  programs = {
    fish.enable = true;
    # regreet.enable = true;
    xfconf.enable = true;
    virt-manager.enable = true;
    sway = {
      enable = true;
      extraPackages = with pkgs; [swaylock swayidle swaybg];
    };
  };

  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = ["nix-command" "flakes"];
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };
  nixpkgs.overlays = [
    (final: prev: let
      dolphin = prev.kdePackages.dolphin.overrideAttrs (old: {
        patches =
          (old.patches or [])
          ++ [
            (prev.writeText "disable-dolphin-alternate-background.patch" ''
              diff --git a/src/kitemviews/kstandarditemlistview.cpp b/src/kitemviews/kstandarditemlistview.cpp
              --- a/src/kitemviews/kstandarditemlistview.cpp
              +++ b/src/kitemviews/kstandarditemlistview.cpp
              @@ -1,5 +1,5 @@
                  setAcceptDrops(true);
                  setScrollOrientation(Qt::Vertical);
                  setVisibleRoles({"text"});
                  -    setAlternateBackgrounds(true);
                  +    setAlternateBackgrounds(false);
                   }
            '')
          ];
      });
    in {
      kdePackages =
        prev.kdePackages
        // {
          inherit dolphin;
        };
    })
  ];
  environment = {
    systemPackages = with pkgs; [
      wget
      vim
      python3
      htop
      btop
      tldr
      tree
      usbutils
      usb-modeswitch
      usb-modeswitch-data
      roboto
      roboto-mono
      solaar
      pipewire
      zip
      unzip
      p7zip
      kdePackages.okular
      kdePackages.kate
      kdePackages.breeze
      kdePackages.breeze-icons
      kdePackages.breeze-gtk
      kdePackages.dolphin
      kdePackages.dolphin-plugins
      thunar
      thunar-volman
      thunar-archive-plugin
      xarchiver
      vlc
      font-manager
      libreoffice
      alejandra
      pdfarranger
      loupe
    ];
    etc."xdg/menus/applications.menu".source = "${pkgs.kdePackages.plasma-workspace}/etc/xdg/menus/plasma-applications.menu";
  };

  fonts.packages = with pkgs; [nerd-fonts.symbols-only];

  services = {
    xserver.xkb = {
      layout = "de";
      variant = "nodeadkeys";
    };
    displayManager.regreet.enable = true;
    openssh.enable = true;
    blueman.enable = true;
    gvfs.enable = true;
    tumbler.enable = true;
    udev.packages = [pkgs.solaar];
    udisks2 = {
      enable = true;
      mountOnMedia = true;
    };
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };
  };

  hardware = {
    bluetooth = {
      enable = true;
      powerOnBoot = true;
    };
    logitech.wireless.enable = true;
  };

  security = {
    polkit.enable = true;
    rtkit.enable = true;
  };

  virtualisation.libvirtd = {
    enable = true;
    onBoot = "start";
  };

  systemd.services.libvirt-default-network = {
    description = "Ensure libvirt default network is active";
    after = ["libvirtd.service"];
    wantedBy = ["multi-user.target"];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      ExecStart = "${pkgs.bash}/bin/bash ${pkgs.replaceVars ./scripts/libvirt-network-setup.sh {
        libvirt = pkgs.libvirt;
      }}";
    };
  };

  system.stateVersion = "26.05";
}
