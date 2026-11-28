{ self, ... }:
{
  imports = [
    self.modules.darwin.devtools
    self.modules.darwin.home-manager-config
    self.modules.darwin.nix-config
    self.modules.darwin.nix-path
    self.modules.darwin.nix-settings
    self.modules.darwin.nixpkgs-config
    self.modules.darwin.sops-nix
    ./defaults.nix
    self.modules.darwin.homebrew
  ];
}
