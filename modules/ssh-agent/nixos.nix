{ config, lib, ... }:
let
  cfg = config.security.ssh-agent;
in
{
  options.security.ssh-agent.enable = lib.mkOption {
    type = lib.types.bool;
    default = false;
    description = lib.mkDoc ''
      Enable ssh-agent auth support for passwordless sudo  via 'rssh'.
    '';
  };

  config = lib.mkIf cfg.enable {
    programs.ssh.startAgent = true;
    security.sudo.enable = true;
    security.pam = {
      rssh = {
        enable = true;
        settings.auth_key_file = "/etc/ssh/authorized_keys.d/$ruser";
      };
      services.sudo.rssh = true;
    };
  };
}
