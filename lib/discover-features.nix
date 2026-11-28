# Discover direct feature directories and expose class-tagged import wrappers.
{ root }:
let
  inherit (builtins)
    attrNames
    filter
    listToAttrs
    pathExists
    readDir
    ;

  entries = readDir root;
  features = filter (name: entries.${name} == "directory" && builtins.substring 0 1 name != "_") (
    attrNames entries
  );

  classes = {
    nixos = "nixos";
    darwin = "darwin";
    home = "homeManager";
  };

  exportsFor =
    class:
    listToAttrs (
      builtins.concatMap (
        name:
        let
          feature = root + "/${name}";
          paths = filter pathExists (
            if class == "home" then
              [ (feature + "/home.nix") ]
            else
              [
                (feature + "/system.nix")
                (feature + "/${class}.nix")
              ]
          );
        in
        if paths == [ ] then
          [ ]
        else
          [
            {
              inherit name;
              value = {
                _class = classes.${class};
                imports = paths;
              };
            }
          ]
      ) features
    );
in
listToAttrs (
  builtins.concatMap (
    class:
    let
      exports = exportsFor class;
    in
    if exports == { } then
      [ ]
    else
      [
        {
          name = class;
          value = exports;
        }
      ]
  ) (attrNames classes)
)
