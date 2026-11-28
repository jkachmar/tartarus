{
  description = "";

  outputs =
    inputs@{ flake-parts, ... }:
    let
      discoverFeatures = import ./lib/discover-features.nix;
      modules = discoverFeatures {
        root = ./modules;
      };
      profiles = discoverFeatures {
        root = ./profiles;
      };
    in
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "aarch64-darwin"
        "x86_64-darwin"
        "x86_64-linux"
      ];
      imports = import ./lib/flake-modules.nix { root = ./flake; } ++ [
        ./hosts/chronos
        ./hosts/moros
        ./hosts/prometheus
      ];

      flake = {
        # Reusable modules and compositions are discoverable exports. They are
        # never imported into a system or home implicitly.
        inherit modules profiles;
        # Expose the default nixpkgs config that's shared by all package sets.
        nixpkgs-config = {
          allowUnfree = true;
        };
        # Expose different overlays for the 'stable' & 'unstable' package sets.
        overlays = {
          lix = import ./overlays/lix.nix;
          stable = import ./overlays/stable.nix;
          unstable = import ./overlays/unstable.nix;
        };
      };
    };

  inputs = {
    # Package sets.
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    unstable.url = "github:nixos/nixpkgs/nixos-unstable-small";

    # macOS system management.
    darwin = {
      url = "github:lnl7/nix-darwin/nix-darwin-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # User config management.
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Flake module management.
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };

    # Autoformatting via 'nix fmt'.
    treefmt = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:numtide/treefmt-nix";
    };

    # Partition management.
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Secret management.
    sops-nix = {
      url = "github:mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
}
