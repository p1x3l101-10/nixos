{ ext
, lib
, stdenv
, fetchFromGitHub
, updaters
, outlineColor ? "#FFFFFF"
, baseColor ? "#4D4D4D"
}:

let
  info = builtins.fromJSON (builtins.readFile ./info.json);
in stdenv.mkDerivation (final: {
  name = "BreezeX_Cursor";
  inherit (info) version;

  src = fetchFromGitHub {
    owner = "ful1e5";
    repo = "BreezeX_Cursor";
    inherit (info.src) rev hash;
  };

  passthru.updateScript = updaters.github {
    inherit (final.src) owner repo;
  };
})
