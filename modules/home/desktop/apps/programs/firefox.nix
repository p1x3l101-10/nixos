{ config, pkgs, ... }@hmArgs:

let
  defaultProfile = "zusmmr59.default";
  loadValue = fileName: import (./. + "/support/firefox/${fileName}.nix") hmArgs;
in {
  programs.firefox = {
    enable = true;
    configPath = "${config.xdg.configHome}/mozilla/firefox";
    policies = loadValue "policies";
    profiles."${defaultProfile}" = {
      isDefault = true;
      extensions = {
        force = true;
        inherit (loadValue "extensions") packages settings;
      };
      settings = loadValue "config";
      search = {
        force = true;
        inherit (loadValue "searchEngines") default engines;
      };
      bookmarks = {
        force = true;
        settings = loadValue "bookmarks";
      };
      inherit (loadValue "chrome") userContent userChrome;
    };
  };
  stylix.targets.firefox.profileNames = [ defaultProfile ];
  home.sessionVariables.MOZ_ENABLE_WAYLAND = 1;
}
