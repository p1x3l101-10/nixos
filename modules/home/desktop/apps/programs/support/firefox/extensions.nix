{ ext, ... }:

let
  types = ext.lib.infusion.mkTypes "Firefox Extensions" (yants: with yants; {
    validExtensionBlock = struct "validExtensionBlock" {
      force = bool;
      settings = attrs any;
      packages = list drv;
    };
    processedExtension = struct "processedExtension" {
      addonId = string;
      settings = attrs any;
      package = drv;
      permissions = option (list string);
    };
    extensionConfig = struct "extensionConfig" {
      settings = attrs any;
      permissions = option (list string);
    };
  });
  inherit (types) defun;
  filterNull = defun (with types; [ (list (option any)) (list any) ]) (list:
    builtins.filter (x: !builtins.isNull x) list
  );
  processExtensions = defun (with types; [ (list (either processedExtension drv)) validExtensionBlock ]) (extensionList:
    {
      force = true;
      settings = builtins.listToAttrs (filterNull (map
        (x:
          if (types.processedExtension.check x) then (
            {
              name = x.addonId;
              value = {
                force = true;
                inherit (x) settings permissions;
              };
            }
          ) else (
            null
          )
        )
        extensionList
      ));
      packages = (map
        (x:
          if (types.drv.check x) then (
            x
          ) else (
            x.package
          )
        )
        extensionList
      );
    }
  );

  flakeRepo = flakeName: usesLegacyPackages: ext.inputs.${flakeName}.${if usesLegacyPackages then "legacyPackages" else "packages"}.${ext.system};
  nurRepo = repoName: (flakeRepo "nur" true).repos.${repoName};
in

types.validExtensionBlock (processExtensions (import ./raw/extensions.nix {
  extensionRepos = {
    ryceeNur = (nurRepo "rycee").firefox-addons;
  };
  mkConfExtension = defun (with types; [ drv extensionConfig processedExtension ]) (package: config:
    {
      inherit (package) addonId;
      inherit (config) settings;
      inherit package;
      permissions = (
        if (builtins.hasAttr "permissions" config) then (
          config.permissions
        ) else (
          null
        )
      );
    }
  );
}))
