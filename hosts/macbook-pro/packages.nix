{ pkgs, inputs, ... }:

{
  # fonts
  fonts.packages = with pkgs; [
    noto-fonts
    jetbrains-mono
    nerd-fonts.jetbrains-mono
  ];

  # packages

  environment.systemPackages = with pkgs; [
    # android
    android-tools
    unstable.scrcpy

    # nix
    nil
    nixfmt

    # docker
    unstable.colima
    docker
    docker-compose
    docker-buildx
    docker-sbx
    dive

    # video
    go-10mb-video # from overlay
    yt-dlp
    wget
    ffmpeg
    fdk-aac-encoder

    # dev
    gh
    hyperfine
    nodejs_26
    corepack
    go
    python314
    awscli2
    cmake
    pkg-config
    platformio
    # opencode
    inputs.codex-cli-nix.packages.${pkgs.stdenv.hostPlatform.system}.default
    unstable.antigravity-cli
    rustup
    typst
    uv
    trivy

    # manipulation
    imagemagick
    ghostscript

    # util
    macmon
    htop
    qemu_full
    rsync
  ];
}
