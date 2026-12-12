{ config, ext, ... }:

let
  types = ext.lib.infusion.mkTypes "Firefox Policies" (yants: with yants; rec {
    AIControlValue = enum "AIControl Value" [
      "available"
      "blocked"
    ];
    AIControl = struct "AIControl" {
      Value = AIControlValue;
      Locked = bool;
    };
  });
  inherit (types) defun;
in 

import ./raw/policies.nix {
  functions = {
    AIControls.process = defun (with types; [ (attrs bool) (attrs AIControl) ]) (attrs: builtins.mapAttrs
      (_: enabled:
        {
          Value = (
            if enabled then "available" else "blocked"
          );
          Locked = true;
        }
      )
      attrs
    );
  };
  inherit (config.home) homeDirectory;
}
