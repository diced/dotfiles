{
  lib,
  buildGoModule,
  fetchFromGitHub,
  ffmpeg,
  fdk-aac-encoder,
}:
buildGoModule rec {
  pname = "10mb.video";
  version = "e5cd1ed583d6fce1e2552a91d48959f3243d341f";

  src = fetchFromGitHub {
    owner = "ugjka";
    repo = "10mb.video";
    rev = version;
    sha256 = "sha256-vYId1/sKz8DWjxbP5VmyzCEoBkSIxodgdfAsbUSdbKk=";
  };

  vendorHash = null;
  subPackages = [ "." ];
  buildInputs = [
    ffmpeg
    fdk-aac-encoder
  ];

  meta = with lib; {
    description = "Fit a video into a 10mb file (Discord nitro pls?)";
    homepage = "https://github.com/ugjka/10mb.video";
    license = licenses.mit;
    maintainers = [ ];
    platforms = platforms.all;
    mainProgram = "10mb.video";
  };
}
