{ ext
, stdenvNoCC
, updaters
, fetchFromGitHub
}:

let
  info = builtins.fromJSON (builtins.readFile ./info.json);
in stdenvNoCC.mkDerivation (final: {
  name = "SpaceTheme";
  version = info.src.rev;
  src = fetchFromGitHub {
    owner = "SpaceTheme";
    repo = "Steam";
    inherit (info.src) rev hash;
  };

  installPhase = ''
    cp -r $src $out
  '';

  passthru.updateScript = updaters.github {
    inherit (final.src) owner repo;
  };
})
