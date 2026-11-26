{ ... }: {
  boot.kernelParams = [ "video=DP-1:2560x1440@60" ];

  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot = {
    consoleMode = "max";
    enable = true;
    configurationLimit = 10;

    edk2-uefi-shell.enable = true;

    windows."10" = {
      title = "Windows 10";
      efiDeviceHandle = "HD1b";
    };
  };
}
