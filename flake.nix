{
  description = "Конфигурация NixOS для этого ПК";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

    cosmic-manager = {
      url = "github:HeitorAugustoLN/cosmic-manager";
      inputs = {
        nixpkgs.follows = "nixpkgs";
      };
    };
  };

  outputs =
    { self, nixpkgs, ... }@inputs:
    let
      arch = "x86_64-linux";
      stateVersion = "25.11";
    in
    {
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        system = arch;
        specialArgs = { inherit inputs; };
        modules = [
          {
            nixpkgs.config.allowUnfree = true;
            system = { inherit stateVersion; };
          }
          ./configuration.nix
          ./hardware-configuration.nix
        ];
      };
    };
}
