{ self, ... }:
{
  imports = [
    self.profiles.nixos.base
    self.modules.nixos.fail2ban
    self.modules.nixos.nginx-profile
    self.modules.nixos.openssh
    ./defaults.nix
    self.modules.nixos.smartd
    self.modules.nixos.zram-swap
  ];
}
