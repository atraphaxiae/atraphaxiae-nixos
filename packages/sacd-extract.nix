{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
  libxml2
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "sacd-extract";
  version = "0.3.9.3";

  src = fetchFromGitHub {
    owner = "sacd-ripper";
    repo = "sacd-ripper";
    tag = finalAttrs.version;
    hash = "sha256-2nHeXcUXr+YHRmu9L+OA3eqZthUCas+VDLswUCXsxbg=";
  };

  nativeBuildInputs = [ cmake ];

  buildInputs = [ libxml2 ];

  postPatch = ''
    substituteInPlace tools/sacd_extract/CMakeLists.txt \
      --replace-fail \
        'cmake_minimum_required(VERSION 2.6)' \
        'cmake_minimum_required(VERSION 3.5)'
  '';

  CFLAGS = "-Wno-incompatible-pointer-types";

  dontUseCmakeConfigure = true;

  buildPhase = ''
    runHook preBuild

    mkdir -p build
    cd build

    cmake ../tools/sacd_extract \
      -DCMAKE_BUILD_TYPE=Release

    make

    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    install -Dm755 sacd_extract \
      $out/bin/sacd_extract

    runHook postInstall
  '';

  meta = {
    description = "Extract DSD files from an SACD image";
    homepage = "https://sacd-ripper.github.io/";
    license = lib.licenses.gpl2Plus;
    platforms = [ "x86_64-linux" ];
    mainProgram = "sacd_extract";
  };
})
