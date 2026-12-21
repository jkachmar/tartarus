{
  config,
  lib,
  self,
  ...
}:
let
  username = "jkachmar";
in
{
  imports = [ self.modules.nixos.ssh-agent ];

  security.ssh-agent.enable = true;

  # FIXME: I should make a system-level admin user for this stuff & then have
  # my personal user managed by 'kanidm' or something.
  users.users.${username} = {
    name = username;
    uid = 1000;
    extraGroups = [
      "downloads"
      "media"
      "wheel"
    ];
    isNormalUser = true;
    hashedPassword = "$y$j9T$tKbi4gllRzzbgh2p1Wd6N/$Pc0Ae3q81nXmKV3GsFIIbC345Rmf4KZTDjrsw982Lj3";
    openssh.authorizedKeys.keys = [
      # yubikey
      "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAINdZh6a9J0gVx6I0PF/Xny48d9o1ooKMbgEi+SAwuiHHAAAACXNzaDptb3Jvcw== jkachmar@moros"
      # yubikey-agent
      "ecdsa-sha2-nistp384 AAAAE2VjZHNhLXNoYTItbmlzdHAzODQAAAAIbmlzdHAzODQAAABhBIUq80zxm5qVqNG7O/PYjkYzSkUYoQiCB+vwyh/RP+lRNIY8mbOVK05BeoAGpO5fYj1DY30Pqb2hzu4mn7KQ6J/Ia9OEbl2MTPjqjXoFcZ9LbuBi8YBNxEIfmFQWUyuWsQ=="
    ];
  };
  users.groups.${username}.gid = 1000;
  nix.settings = {
    allowed-users = [ username ];
    trusted-users = [ username ];
  };
}
