{ ... }: {
  hardware.cpu.intel.updateMicrocode = true;
  services.fstrim.enable = true;
}
