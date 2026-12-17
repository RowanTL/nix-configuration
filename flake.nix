{
  description = "System Configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    # temporary: godot_4_8 is merged in master but not yet in nixos-unstable
    nixpkgs-godot.url = "github:nixos/nixpkgs/912590dfa4bbdac9931a1fb497d96d27ec215d7d";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    noctalia = {
      url = "github:noctalia-dev/noctalia";
    };
    noctalia-greeter = {
      url = "github:noctalia-dev/noctalia-greeter";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    tf2-nix = {
      url = "github:RowanTL/tf2-nix";
    };
    serein = {
      url = "github:ViceVerse-cz/Serein";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, ... } @ inputs:
  let
    system = "x86_64-linux";

    pkgs = import nixpkgs {
      inherit system;

      config = {
        allowUnfree = true;
        nvidia.acceptLicense = true;
      };
    };

    mkSystem = name: nixpkgs.lib.nixosSystem {
      specialArgs = { inherit system; inherit inputs; };

      modules = [
        ./hosts/${name}/configuration.nix

        inputs.noctalia-greeter.nixosModules.default

        {
          nixpkgs.overlays = [
            (import ./modules/overlays)
          ];
        }

        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.extraSpecialArgs = { inherit system; inherit inputs; };

          home-manager.users.rowan = import ./hosts/${name}/home.nix;
        }
      ];
    };
  in
  {
    nixosConfigurations = nixpkgs.lib.genAttrs [
      "rowan-laptop"
      "rowan-gaming"
      "rowan-desktop"
      "rowan-server"
      "rowan-laptop-test"
    ] (name: mkSystem name);
  };
}
