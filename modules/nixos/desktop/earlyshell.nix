{ ... }:

{
  boot.kernelParams = [
    "systemd.debug_shell"
    "single"
    "systemd.debug_shell=tty1"
  ];
}
