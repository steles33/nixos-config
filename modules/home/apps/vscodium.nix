{
  config,
  pkgs,
  ...
}: {
  programs.vscodium = {
    enable = true;
    package = pkgs.vscodium;
    profiles.default = {
      extensions = with pkgs.vscode-extensions; [
        jnoortheen.nix-ide
        kamadorueda.alejandra
      ];
      userSettings = {
        "window.zoomLevel" = 1.25;
        #  "workbench.colorTheme" = "Light 2026";
        #  "editor.fontSize" = 20;
        #  "editor.fontFamily" = "'JetBrainsMono Nerd Font', monospace";
        #  "terminal.integrated.fontFamily" = "'JetBrainsMono Nerd Font Mono'";
      };
    };
  };
}
