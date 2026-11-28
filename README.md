# tartarus

<p align="center">
  <a href="tartarus.jpg">
    <img src="tartarus.jpg" height="auto" width="500px" alt="image of Tartarus from Hades 2">
  </a>
</p>

> How exactly the Titan escaped an inescapable prison, he alone can say. But the
> groaning wheels and machinery throughout the place have grown more prevalent
> since his return, suggesting long-dormant plans that came finally to fruition.

## tl;dr

A mix of system- & user-level configurations for the machines that I
administer; shared here for convenience and in case anyone else finds them
useful.

### structure

- [`hosts/`](./hosts): host configurations
  - [`chronos/`](./hosts/chronos): NixOS home server & NAS
  - [`moros/`](./hosts/moros): personal laptop (M2 MacBook Pro)
  - [`prometheus/`](./hosts/prometheus): work-issued laptop (M4 MacBook Pro)
- [`modules/`](./modules): reusable building blocks, discovered from direct feature directories and exported as `self.modules.{nixos,darwin,home}.<feature>`
- [`profiles/`](./profiles): reusable module compositions, exported as `self.profiles.{nixos,darwin,home}.<profile>`
- [`flake/`](./flake): [`flake-parts`] modules imported from direct `*.nix` files in lexical order
- [`overlays/`](./overlays): overlays that are exposed in this flake & applied to some of the package sets I use
- [`modules/jkachmar/`](./modules/jkachmar): personal user configuration

#### modules

Directories `modules/` and `profiles/` are automatically discovered by name,
and configuration is automatically merged according to convention:
- `system.nix` defines shared by NixOS & Darwin configurations
- `nixos.nix` & `darwin.nix` defines configurations for their respective systems
- `home.nix` defines configurations for `home-manager`

Other files and nested directories are not discovered, and directories
beginning with `_` are ignored.

#### profiles

Profiles are collections of modules and default configuration values, such that
importing a profile automatically applies the configuration specified by that
profile.

For example: Chronos imports `self.profiles.nixos.server` and enables nginx
separately.

[`nix-darwin`]: https://www.github.com/nix-darwin/nix-darwin
[`disko`]: https://www.github.com/nix-community/disko
[`home-manager`]: https://www.github.com/nix-community/home-manager
[`flake-parts`]: https://www.github.com/hercules-ci/flake-parts

## notes

### disko

`chronos`'s root partition can be formatted using its `diskoConfigurations`
entry; when run from this flake's directory, the following will wipe the NVMe
drive & install NixOS on the host:

```bash
$ nix develop
$ disko --flake .#hrodreptus --mode zap_create_mount
$ nixos-install --flake .#chronos --no-root-password
```

`--no-root-password` is necessary if (as the flag implies) `users.users.root`
doesn't have a password set. At the time of writing, root access is handled by
`ssh-agent` & `rssh` PAM, but this is kinda dicey from a recovery PoV.
