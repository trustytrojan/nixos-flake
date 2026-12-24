{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
    }@inputs:
    let
      # Helper function to generate attributes for each supported system
      # This is pretty much just so `nix fmt` can work on the architectures below
      forAllSystems = nixpkgs.lib.genAttrs [
        "aarch64-linux"
        "x86_64-linux"
      ];
    in
    {
      formatter = forAllSystems (system: nixpkgs.legacyPackages.${system}.nixfmt);

      nixosConfigurations.x1-yoga = nixpkgs.lib.nixosSystem {
        modules = [
          # Hardware-specific configuration
          ./system/x1-yoga.nix

          # Hardware-agnostic configuration
          ./system/configuration.nix

          # Home Manager: sets up my desktop environment, apps, etc.
          # TODO: Remove this module from the NixOS configuration; make it a Home Manager configuration instead.
          # It's full of bloat for most systems.
          home-manager.nixosModules.home-manager
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              users.t = import ./user/home.nix;
              backupFileExtension = "old";
            };
          }
        ];
      };
    };
}
