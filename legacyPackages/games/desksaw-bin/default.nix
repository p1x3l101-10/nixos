{ ext
, lib
, stdenv
, fetchurl
, unzip
, makeWrapper
, autoPatchelfHook
# Linktime deps
, zlib
, lttng-ust_2_12
, libgcc
# Runtime deps
, wayland
, libxi
, libxinerama
}:

let
  info = builtins.fromJSON (builtins.readFile ./info.json);
  binVersionCode = builtins.replaceStrings [ "." ] [ "" ] info.version;
  runtimeDeps = [
    wayland
    libxi
    libxinerama
  ];
in stdenv.mkDerivation (final: {
  name = "desksaw-bin";
  inherit (info) version;
  src = fetchurl {
    inherit (info.src) url hash;
  };

  nativeBuildInputs = [
    unzip
    autoPatchelfHook
    makeWrapper
  ];

  buildInputs = runtimeDeps ++ [
    # Stuff autoPatchelf requires
    zlib
    lttng-ust_2_12.out
    libgcc
    stdenv.cc.cc.lib
  ];

  unpackPhase = ''
    unzip $src
  '';

  buildPhase = ''
    chmod +x linux/deskSaw${binVersionCode}LINUX.x86_64 
    chmod +x linux/deskSaw${binVersionCode}LINUX.sh
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p $out/libexec
    mv linux $out/libexec/desksaw
    mkdir -p $out/bin
    ln -s ../libexec/desksaw/deskSaw${binVersionCode}LINUX.sh $out/bin/desksaw

    runHook postInstall
  '';

  fixupPhase = ''
    wrapProgram $out/bin/desksaw \
      --set LD_LIBRARY_PATH "/run/current-system/sw/lib:${lib.strings.makeLibraryPath runtimeDeps}"
  '';
})
