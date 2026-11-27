{
  nixosModules,
  ...
}:

{
  imports = [
    "${nixosModules}/docker"

    # (import "${nixosModules}/docker/media.nix" { dataDir = "/block/media"; })
    # (import "${nixosModules}/docker/yamtrack.nix" { dataDir = "/block/yamtrack"; })
    (import "${nixosModules}/docker/vaultwarden.nix" { dataDir = "/block/vaultwarden"; })
    (import "${nixosModules}/docker/stalwart.nix" { dataDir = "/block/stalwart"; })
    (import "${nixosModules}/docker/wakapi.nix" { dataDir = "/block/wakapi"; })
    # (import "${nixosModules}/docker/rmfakecloud.nix" { dataDir = "/block/rmfakecloud"; })
    (import "${nixosModules}/docker/rmcsv.nix" { dataDir = "/block/rmcsv"; })
  ];
}
