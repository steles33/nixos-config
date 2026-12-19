{
  config,
  lib,
  pkgs,
  ...
}: let
  c = config.lib.stylix.colors;
  schemeName = "StylixDolphin";
  rgb = base: "${c."${base}-rgb-r"},${c."${base}-rgb-g"},${c."${base}-rgb-b"}";
  colorGroup = background: alternate: foreground: {
    BackgroundNormal = rgb background;
    BackgroundAlternate = rgb alternate;
    ForegroundNormal = rgb foreground;
    ForegroundActive = rgb foreground;
    ForegroundInactive = rgb "base04";
    ForegroundLink = rgb "base0D";
    ForegroundVisited = rgb "base0E";
    ForegroundNegative = rgb "base08";
    ForegroundNeutral = rgb "base0A";
    ForegroundPositive = rgb "base0B";
    DecorationFocus = rgb "base0D";
    DecorationHover = rgb "base0D";
  };
  scheme = {
    General = {
      ColorScheme = schemeName;
      Name = schemeName;
    };
    Icons.Theme = "Gruvbox-Plus-Dark";
    "Colors:Window" = colorGroup "base00" "base01" "base05";
    "Colors:View" = colorGroup "base00" "base00" "base05";
    "Colors:Button" = colorGroup "base01" "base02" "base05";
    "Colors:Tooltip" = colorGroup "base01" "base02" "base05";
    "Colors:Complementary" = colorGroup "base00" "base01" "base05";
    "Colors:Header" = colorGroup "base01" "base02" "base05";
    "Colors:Selection" = colorGroup "base0D" "base0D" "base00";
  };
in {
  home.packages = [
    pkgs.qt6Packages.qt6ct
    # pkgs.qt6Packages.qtstyleplugin-kvantum
  ];

  qt = {
    enable = true;
    # platformTheme.name = lib.mkForce "qtct";
    style.name = lib.mkForce "breeze";
    qt6ctSettings.Fonts.general =
      lib.mkForce
      ''"${config.stylix.fonts.sansSerif.name},${toString config.stylix.fonts.sizes.applications}"'';
    kde.settings.kdeglobals = {
      General.ColorScheme = schemeName;
      KDE.widgetStyle = "Breeze";
    };
  };

  # xdg.configFile."Kvantum/kvantum.kvconfig".text = ''
  #   [General]
  #   theme=KvDark
  # '';

  xdg.dataFile."color-schemes/${schemeName}.colors".text =
    lib.generators.toINI {} scheme;
}
