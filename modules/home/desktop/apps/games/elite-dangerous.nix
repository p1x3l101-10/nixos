{ pkgs, ... }:

{
  home.packages = with pkgs; [
    min-ed-launcher
    #edhm-ui
    edmarketconnector
  ];
  home.allowedUnfree.packages = [
    "edhm-ui"
  ];
}
