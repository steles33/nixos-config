{
  config,
  lib,
  ...
}: let
  c = config.lib.stylix.colors;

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
in {
  qt = {
    enable = true;
    platformTheme.name = lib.mkForce "kde";
    style.name = lib.mkForce "breeze";

    kde.settings.kdeglobals = {
      General.ColorScheme = lib.concatStrings (lib.filter lib.isString (builtins.split "[^a-zA-Z]" c.scheme));
      KDE.widgetStyle = "Breeze";
      Icons.Theme = "Gruvbox-Plus-Dark";

      "Colors:Window" = colorGroup "base00" "base01" "base05";
      "Colors:View" = colorGroup "base00" "base00" "base05";
      "Colors:Button" = colorGroup "base01" "base02" "base05";
      "Colors:Tooltip" = colorGroup "base01" "base02" "base05";
      "Colors:Complementary" = colorGroup "base00" "base01" "base05";
      "Colors:Header" = colorGroup "base01" "base02" "base05";
      "Colors:Selection" = colorGroup "base0D" "base0D" "base00";
    };
  };
}
