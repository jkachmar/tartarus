final: prev: {
  plex-plexpass = final.plex.override { plexRaw = final.plexRaw-plexpass; };
  plexRaw-plexpass = final.callPackage ./plexpass { };

  # Keep these package updates available on the stable package set until
  # their nixpkgs updates are included in the selected release branch.
  # https://github.com/NixOS/nixpkgs/pull/596128
  # https://github.com/NixOS/nixpkgs/pull/596923
  age = prev.age.overrideAttrs (_old: rec {
    version = "1.4.0";
    src = final.fetchFromGitHub {
      owner = "FiloSottile";
      repo = "age";
      rev = "v${version}";
      hash = "sha256-nigbTdhVWlG9Hc6zuMg2Fdxub3AxMul9YIlV1yGhKtA=";
    };
    vendorHash = "sha256-cNh9U7OjoxewskX/+Ezln+U7p44g2h+Zx1dVKAaK6Ww=";
  });

  age-plugin-yubikey = prev.age-plugin-yubikey.overrideAttrs (
    finalAttrs: _old: {
      version = "0.6.0";
      src = final.fetchFromGitHub {
        owner = "str4d";
        repo = "age-plugin-yubikey";
        rev = "v${finalAttrs.version}";
        hash = "sha256-BLiwOLXYR8cXV0RwB/mgGeYubAi3vwvvkHpnZz2FayY=";
      };
      cargoDeps = final.rustPlatform.fetchCargoVendor {
        inherit (finalAttrs) src;
        name = "age-plugin-yubikey-${finalAttrs.version}";
        hash = "sha256-vtamtRysiB22GA40gaeScQiElH9+VZcSa97CjTodhHA=";
      };
    }
  );
}
