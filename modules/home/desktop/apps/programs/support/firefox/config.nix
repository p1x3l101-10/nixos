{ ext, ... }:

ext.lib.attrsets.compressAttrs "." (import ./config.raw.nix)
