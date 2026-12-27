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
      self, # This is required, don't question it
      nixpkgs,
      home-manager,
    }:
    let
      # Helper function to generate attributes for each supported system
      # This is pretty much just so `nix fmt` can work on the architectures below
      forAllSystems = nixpkgs.lib.genAttrs [
        "aarch64-linux"
        "x86_64-linux"
      ];
      allowUnfree = {
        nixpkgs.config.allowUnfree = true;
      };
    in
    {
      formatter = forAllSystems (system: nixpkgs.legacyPackages.${system}.nixfmt);

      nixosConfigurations.x1-yoga = nixpkgs.lib.nixosSystem {
        modules = [
          ./system/configuration.nix
          ./system/x1-yoga.nix
          allowUnfree
        ];
      };

      homeConfigurations."t@x1-yoga" = home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs.legacyPackages.x86_64-linux;
        modules = [
          ./user/home.nix
          ./user/x1-yoga.nix
          allowUnfree
        ];
      };
    };
}
