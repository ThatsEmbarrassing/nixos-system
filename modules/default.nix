{ ... }: {
  imports = [
    ./apps
    ./cli
    ./hardware
    ./utils

    ./cosmic.nix
    ./nix-ld.nix
    ./locale.nix
    ./packages.nix
    ./store.nix
    ./users.nix
  ];
}
