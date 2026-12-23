{ pkgs, ... }:
{
  # Drawing tablet driver
  hardware.opentabletdriver.enable = true;

  # Install the `sni` binary and udev rules (SNI + GC Adapter)
  services.udev.packages = [
    pkgs.dolphin-emu
    (pkgs.writeTextDir "lib/udev/rules.d/70-peripherals.rules" ''
      SUBSYSTEM=="hidraw", ATTRS{idVendor}=="2e3c", ATTRS{idProduct}=="c365", TAG+="uaccess"
      SUBSYSTEM=="input", KERNEL=="event*", ENV{ID_INPUT_KEYBOARD}=="1", TAG+="uaccess"
      SUBSYSTEM=="input", KERNEL=="event*", ENV{ID_INPUT_TABLET}=="1", TAG+="uaccess"
    '')
  ];

  # Grant active session access to tablet and keyboard
  services.udev.extraRules = ''
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="2e3c", ATTRS{idProduct}=="c365", TAG+="uaccess"
    SUBSYSTEM=="input", KERNEL=="event*", ENV{ID_INPUT_KEYBOARD}=="1", TAG+="uaccess"
    SUBSYSTEM=="input", KERNEL=="event*", ENV{ID_INPUT_TABLET}=="1", TAG+="uaccess"
  '';
}
