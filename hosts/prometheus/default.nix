{
  inputs,
  lib,
  self,
  withSystem,
  ...
}:
{
  flake.darwinConfigurations.prometheus = withSystem "aarch64-darwin" (
    {
      pkgs,
      unstable,
      system,
      ...
    }:
    inputs.darwin.lib.darwinSystem {
      specialArgs = { inherit inputs self unstable; };
      modules = [
        self.profiles.darwin.darwin
        { nixpkgs.hostPlatform = system; }
        ./configuration.nix
      ];
    }
  );
}
