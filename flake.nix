{
  description = "My Declarative NixOS System";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    stylix = {
      url = "github:nix-community/stylix/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    calibre-plugins.url = "github:nydragon/calibre-plugins";

    look.url = "github:kunkka19xx/look";
  };

  outputs = {
    self,
    nixpkgs,
    home-manager,
    stylix,
    calibre-plugins,
    ...
  } @ inputs: {
    nixosConfigurations.m920q = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      modules = [
        ./hosts/m920q/configuration.nix
        stylix.nixosModules.stylix
        home-manager.nixosModules.home-manager
        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            backupFileExtension = "backup";

            extraSpecialArgs = {
              calibrePlugins = calibre-plugins;
            };

            users.steles33 = {
              imports = [
                ./home.nix
                inputs.look.homeModules.default
              ];

              programs.lookapp = {
                enable = true;
                package = null;
                theme = "gruvbox";
                settings.ui_font_size = 28;
              };
            };
          };
        }
        inputs.look.nixosModules.default
        {
          programs.lookapp.enable = true;
        }
      ];
    };
  };
}
