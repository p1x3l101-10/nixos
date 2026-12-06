{ ext, ... }:

{
  nix.registry = with ext.inputs; {
    inherit nixpkgs-unfree;
  };
}
