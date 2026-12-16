lib: directory:
let
  entries = removeAttrs (builtins.readDir directory) [ "default.nix" ];
in
lib.concatMapAttrs (
  file: type:
  let
    path = directory + "/${file}";
  in
  if type == "directory" && builtins.pathExists (path + "/default.nix") then
    { ${file} = path + "/default.nix"; }
  else if type == "regular" && lib.hasSuffix ".nix" file then
    { ${lib.removeSuffix ".nix" file} = path; }
  else
    { }
) entries
