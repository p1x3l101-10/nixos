{ lib, ... }:
{
  _module.args = {
    globals = {
      type = "desktop";
      dirs = {
        state = "/nix/host/state";
        cache = "/nix/host/cache";
        keys = "/nix/host/keys";
      };
    };
  };
  imports = [
    ./adb.nix
    ./alfis.nix
    ./corefonts.nix
    ./cleanup.nix
    ./bluetooth.nix
    ./earlyshell.nix
    ./gamemode.nix
    ./home-licences.nix
    ./home.nix
    ./ipfs.nix
    ./kernel.nix
    ./impermanence.nix
    ./nebula.nix
    ./network.nix
    ./nushell.nix
    ./nix-ld.nix
    ./nix.nix
    ./nss.nix
    #./ollama.nix
    ./powerManagement.nix
    ./printing.nix
    ./samba.nix
    #./silence.nix
    ./sound.nix
    ./startupAnim.nix
    ./stylix.nix
    ./tablet.nix
    ./vCamera.nix
    ./vr.nix
    ./yubikey.nix
    ./run0.nix

    ./desktop/flatpak.nix
    #./desktop/fonts.nix
    #./desktop/gnome.nix
    ./desktop/hyprland.nix
    ./desktop/syncthing.nix
    ./desktop/waydroid.nix

    ./games/steam.nix
    ./games/star-citizen.nix
  ];
}
