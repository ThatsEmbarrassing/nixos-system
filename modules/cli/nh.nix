{ ... }: {
  nix.gc.automatic = false;

  programs.nh = {
    enable = true;
    flake = "/etc/nixos";

    clean = {
      enable = true;
      extraArgs = "--keep 5 --keep-since 7d";
    };
  };

  environment.sessionVariables = {
    NH_OS_FLAKE = "/etc/nixos";
  };
}
