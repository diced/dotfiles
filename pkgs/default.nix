{ inputs, ... }:
{
  nixpkgs.overlays = [
    (final: prev: {
      unstable = import inputs.nixpkgs-unstable {
        inherit (prev) config;
        localSystem = prev.stdenv.hostPlatform.system;
      };
      go-10mb-video = final.callPackage ./10mb-video.nix { };
      fladder = final.callPackage ./fladder.nix { };
    })
  ];
}
