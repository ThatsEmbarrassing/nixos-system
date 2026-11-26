#   CPU: Intel Core i5-12400F      GPU: NVIDIA RTX 3060 Ti
#   RAM: 32 GiB                    Network: Realtek RTL8125 2.5GbE
#   SSD: Samsung 870 QVO           DE: COSMIC (Wayland)

{ ... }: {
  imports = [
    ./modules
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  environment.sessionVariables = {
    COSMIC_DISABLE_DIRECT_SCANOUT = "1";
    COSMIC_DISABLE_OVERLAY_SCANOUT = "1";
    NIXOS_OZONE_WL = "1";
  };
}
