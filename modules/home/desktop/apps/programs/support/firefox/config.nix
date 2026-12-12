{ ext, ... }:

ext.lib.attrsets.compressAttrs "." (import ./raw/config.nix)
