# Flake-parts bootstrap convention: import direct regular `*.nix` files from
# ./flake in lexical filename order. Nested directories and other files are
# private implementation details and are not discovered.
{ root }:
let
  entries = builtins.readDir root;
  names = builtins.attrNames entries;
  isModule = name: entries.${name} == "regular" && builtins.match ".*\\.nix" name != null;
in
map (name: root + "/${name}") (builtins.filter isModule names)
