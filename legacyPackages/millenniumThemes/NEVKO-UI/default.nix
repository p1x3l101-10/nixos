{ ext
, stdenvNoCC
, fetchFromGitHub
}:

let
  info = builtins.fromJSON (builtins.readFile ./info.json);
in stdenvNoCC.mkDerivation {
  name = "NEVKO-UI";
  version = info.src.rev;
  src = fetchFromGitHub {
    owner = "dotFelixan";
    repo = "NEVKO-UI";
    inherit (info.src) rev hash;
  };

  installPhase = ''
    cp -r $src $out
  '';

  passthru.updateScript = ./update.nu;
}
