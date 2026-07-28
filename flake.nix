{
  description = "Nixos config flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    rose-pine-hyprcursor = {
      url = "github:ndom91/rose-pine-hyprcursor";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    tide-island = {
      url = "github:enhaoswen/Tide-island";
      flake = false;
    };
  };

  outputs = { self, nixpkgs, ... }@inputs: {
    # use "nixos", or your hostname as the name of the configuration
    # it's a better practice than "default" shown in the video
    packages.x86_64-linux.tide-island =
    let
      pkgs = import nixpkgs {
        system = "x86_64-linux";
      };
    in
      pkgs.callPackage ./packages/tide-island.nix {
        inherit inputs;
      };

    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      specialArgs = {inherit inputs;};
      modules = [
        ./hosts/configuration.nix
        inputs.home-manager.nixosModules.default
      ];
    };
  };
}
