{ eLib, inputs, ... }:
{
  imports = [
    ./autoUpgrade.nix
    ./base.nix
    ./bash.nix
    ./cachix.nix
    ./cache.nix
    ./content-addressed.nix
    ./editor.nix
    ./experimental.nix
    ./flake-registry.nix
    ./git.nix
    ./hideGetty.nix
    ./impermanence.nix
    ./ipfs.nix
    ./locale.nix
    ./secureBoot.nix
    ./ssh.nix
    ./tools.nix
    ./yggdrasil.nix
  ];
  #nix.registry = eLib.confTemplates.registry inputs;
}
