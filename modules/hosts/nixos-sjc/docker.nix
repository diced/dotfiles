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
    # V1 data and master key are preserved; see rmcsv-v1.nix for rollback.
    # (import "${nixosModules}/docker/rmcsv-v1.nix" { dataDir = "/block/rmcsv"; })
    (import "${nixosModules}/docker/rmcsv.nix" { dataDir = "/block/rmcsv-v2"; })
  ];
}
