{
  description = "System Configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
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
    blender-cuda = {
      url = "github:adithyagenie/blender-cuda-nixos";
    };
    serein = {
      url = "github:ViceVerse-cz/Serein";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    aeri = {
      url = "github:grapedjuice/ytm-rs";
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
