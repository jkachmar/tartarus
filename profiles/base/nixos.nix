{ self, ... }:
{
  imports = [
    self.modules.nixos.devtools
    self.modules.nixos.home-manager-config
    self.modules.nixos.nix-config
    self.modules.nixos.nix-path
    self.modules.nixos.nix-settings
    self.modules.nixos.nixpkgs-config
    self.modules.nixos.sops-nix
  ];
}
