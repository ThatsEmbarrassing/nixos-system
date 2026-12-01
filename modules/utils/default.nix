{ ... }: {
  imports = [
    ./zapret

    ./docker.nix
    ./flatpak.nix
    ./ollama.nix
  ];
}
