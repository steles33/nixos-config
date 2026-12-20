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

  qt6ctPalette = let
    bg = "#ff${c.base00}";
    bgAlt = "#ff${c.base01}";
    sel = "#ff${c.base02}";
    fg = "#ff${c.base05}";
    fgDim = "#ff${c.base04}";
    link = "#ff${c.base0D}";
    visited = "#ff${c.base0E}";
    active = lib.concatStringsSep ", " [
      fg
      bgAlt
      bg
      bgAlt
      bg
      bg
      fg
      fg
      fg
      bg
      bg
      bg
      sel
      fg
      link
      visited
      bg
      bg
      bgAlt
      fg
      fgDim
    ];
    disabled = lib.concatStringsSep ", " [
      fgDim
      bgAlt
      bg
      bgAlt
      bg
      bg
      fgDim
      fgDim
      fgDim
      bg
      bg
      bg
      sel
      fgDim
      link
      visited
      bg
      bg
      bgAlt
      fgDim
      fgDim
    ];
  in ''
    [ColorScheme]
    active_colors=${active}
    disabled_colors=${disabled}
    inactive_colors=${active}
  '';
in {
  home.packages = [
    pkgs.kdePackages.qt6ct
  ];

  qt = {
    enable = true;
    style.name = lib.mkForce "breeze";
    qt6ctSettings = {
      Appearance = {
        color_scheme_path = "${config.xdg.configHome}/qt6ct/colors/stylix-dolphin.conf";
        custom_palette = true;
        style = "Breeze";
      };
      Fonts.general =
        lib.mkForce
        ''"${config.stylix.fonts.sansSerif.name},${toString config.stylix.fonts.sizes.applications}"'';
    };
    kde.settings.kdeglobals = {
      General.ColorScheme = schemeName;
      KDE.widgetStyle = "Breeze";
    };
  };

  xdg.configFile."qt6ct/colors/stylix-dolphin.conf".text = qt6ctPalette;

  xdg.dataFile."color-schemes/${schemeName}.colors".text =
    lib.generators.toINI {} scheme;
}
