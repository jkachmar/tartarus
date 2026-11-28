{
  inputs,
  lib,
  self,
  withSystem,
  ...
}:
{
  flake.diskoConfigurations = {
    hrodreptus = import ./disks/hrodreptus.nix;
    titan = import ./disks/titan.nix;
  };
  flake.nixosConfigurations.chronos = withSystem "x86_64-linux" (
    { unstable, system, ... }:
    inputs.nixpkgs.lib.nixosSystem {
      inherit system;
      specialArgs = { inherit inputs self unstable; };
      modules = [
        self.profiles.nixos.server
        self.modules.nixos.acme
        self.modules.nixos.downloads-radarr
        self.modules.nixos.downloads-sabnzbd
        self.modules.nixos.downloads-sonarr
        self.modules.nixos.prometheus-node-exporter
        self.modules.nixos.users-groups
        self.modules.nixos.zfs-config
        { nixpkgs.hostPlatform = system; }
        ./configuration.nix
      ];
    }
  );
}
