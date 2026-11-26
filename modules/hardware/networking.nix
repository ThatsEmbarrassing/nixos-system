{ config, ... }: {
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  boot.extraModulePackages = [ config.boot.kernelPackages.r8125 ];
  boot.kernelModules = [ "r8125" ];
  boot.blacklistedKernelModules = [ "r8169" ];
}
