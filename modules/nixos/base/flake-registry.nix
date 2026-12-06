{ ext, ... }:

{
  nix.registry = with ext.inputs; {
    nixpkgs-unfree.flake = nixpkgs-unfree;
  };
}
