{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    music-cli    = { url = "github:0xK92JL4/music-cli";    flake = false; };
    ds4-remapper = { url = "github:0xK92JL4/ds4-remapper"; flake = false; };
    media-center = { url = "github:0xK92JL4/media-center"; flake = false; };
  };

  outputs = { nixpkgs, disko, home-manager, ... }@inputs:
    let
      mkHost = name: nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";

        specialArgs = {
          inherit inputs;
          settings = import ./hosts/${name}/settings.nix // {
            hostname = name;
          };
        };

        modules = [
          disko.nixosModules.disko
          home-manager.nixosModules.home-manager
          ./hosts/${name}
        ];
      };
    in {
      nixosConfigurations = nixpkgs.lib.genAttrs [ "pc" "laptop" ] mkHost;
    };
}
