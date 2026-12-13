{
  description = "My Declarative NixOS System";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    stylix = {
      url = "github:nix-community/stylix";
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
            users.steles33 = import ./home.nix;
            backupFileExtension = "backup";
            extraSpecialArgs = {
              calibrePlugins = calibre-plugins;
            };
          };
        }
        inputs.look.nixosModules.default
        {
          programs.lookapp = {
            enable = true;
            theme = "gruvbox";
          };
        }
      ];
    };
  };
}
