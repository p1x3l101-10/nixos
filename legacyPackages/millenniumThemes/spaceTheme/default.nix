{ ext
, stdenvNoCC
, fetchFromGitHub
}:

let
  info = builtins.fromJSON (builtins.readFile ./info.json);
in stdenvNoCC.mkDerivation {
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

  passthru.updateScript = ./update.nu;
}
