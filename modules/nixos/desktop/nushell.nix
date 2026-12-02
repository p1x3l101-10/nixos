{ config, ... }:

let
  nushellPkg = config.home-manager.users.nova.programs.nushell.package;
in {
  users.users.nova.shell = nushellPkg;
  environment.shells = [ nushellPkg ];
}
