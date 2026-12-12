{ ext
, stdenvNoCC
, updaters
, fetchFromGitHub
}:

let
  info = builtins.fromJSON (builtins.readFile ./info.json);
in stdenvNoCC.mkDerivation (final: {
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

  /*
  passthru.updateScript = updaters.github {
    inherit (final.src) owner repo;
  };
  */
})
