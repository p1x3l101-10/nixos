{ ext
, fetchFromGitHub
}:

let
  info = builtins.fromJSON (builtins.readFile ./info.json);
in fetchFromGitHub {
  owner = "SpaceTheme";
  repo = "Steam";
  inherit (info.src) rev hash;
  passthru.updateScript = ./update.nu;
}
